-- Habilita extensão para UUIDs
create extension if not exists "uuid-ossp";

-- 1. CATÁLOGO DE ATIVIDADES (Os Moldes)
create table public.activities (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  category text not null,
  pillar text not null check (pillar in ('dever', 'acompanhamento', 'diario', 'lazer')),
  appearance text not null check (appearance in ('fixo', 'sob_demanda', 'acesso_rapido')),
  fixed_days int[] default '{}', -- 0 = Domingo, 1 = Segunda ... 6 = Sábado
  time_mode text not null check (time_mode in ('auto', 'interval', 'duration', 'none')),
  is_incremental boolean default false,
  incremental_unit text,
  daily_target numeric,
  fields_schema jsonb not null default '[]'::jsonb,
  qualitative_labels text[] default '{}',
  icon text default 'circle',
  active boolean default true,
  created_at timestamptz default now()
);

-- 2. AGENDA DO "HOJE" (Intenção e Compromissos)
create table public.daily_plan (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid not null references auth.users(id) on delete cascade,
  activity_id uuid not null references public.activities(id) on delete cascade,
  plan_date date not null,
  origin text not null check (origin in ('auto_fixed', 'active_intent')),
  status text not null default 'pending' check (status in ('pending', 'completed', 'failed', 'neutral')),
  created_at timestamptz default now(),
  unique (user_id, activity_id, plan_date)
);

-- 3. REGISTROS & DIÁRIO (Fatos Reais + JSONB Dinâmico + Preparo APIs)
create table public.logs (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid not null references auth.users(id) on delete cascade,
  activity_id uuid not null references public.activities(id) on delete cascade,
  daily_plan_id uuid references public.daily_plan(id) on delete set null,
  log_date date not null,
  started_at timestamptz,
  ended_at timestamptz,
  duration_minutes int,
  numeric_value numeric,
  qualitative_label text,
  custom_data jsonb not null default '{}'::jsonb,
  comment text,
  source text not null default 'manual',
  external_id text,
  created_at timestamptz default now()
);

-- 4. METAS FLEXÍVEIS (Base pronta para o MVP 3)
create table public.goals (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid not null references auth.users(id) on delete cascade,
  activity_id uuid not null references public.activities(id) on delete cascade,
  goal_type text not null check (goal_type in ('weekly_frequency', 'weekly_minutes', 'daily_volume')),
  target_value numeric not null,
  active boolean default true,
  created_at timestamptz default now()
);

-- Índices para performance
create index idx_daily_plan_user_date on public.daily_plan(user_id, plan_date);
create index idx_logs_user_date on public.logs(user_id, log_date);
create index idx_logs_activity on public.logs(activity_id);

-- SEGURANÇA (Row Level Security - Somente você acessa seus dados)
alter table public.activities enable row level security;
alter table public.daily_plan enable row level security;
alter table public.logs enable row level security;
alter table public.goals enable row level security;

create policy "Users manage own activities" on public.activities for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users manage own daily_plan" on public.daily_plan for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users manage own logs" on public.logs for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users manage own goals" on public.goals for all using (auth.uid() = user_id) with check (auth.uid() = user_id);