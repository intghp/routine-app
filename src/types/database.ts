export type Pillar = 'dever' | 'acompanhamento' | 'diario' | 'lazer'

export type Appearance = 'fixo' | 'sob_demanda' | 'acesso_rapido'

export type TimeMode = 'auto' | 'interval' | 'duration' | 'none'

export type PlanOrigin = 'auto_fixed' | 'active_intent'

export type PlanStatus = 'pending' | 'completed' | 'failed' | 'neutral'

export type GoalType = 'weekly_frequency' | 'weekly_minutes' | 'daily_volume'

export type FieldType = 'text' | 'textarea' | 'number' | 'select' | 'tags' | 'boolean'

export interface FieldSchemaItem {
  key: string
  label: string
  type: FieldType
  required?: boolean
  placeholder?: string
  options?: string[]
}

export interface Activity {
  id: string
  user_id: string
  name: string
  category: string
  pillar: Pillar
  appearance: Appearance
  fixed_days: number[]
  time_mode: TimeMode
  is_incremental: boolean
  incremental_unit: string | null
  daily_target: number | null
  fields_schema: FieldSchemaItem[]
  qualitative_labels: string[]
  icon: string
  active: boolean
  created_at: string
}

export interface DailyPlan {
  id: string
  user_id: string
  activity_id: string
  plan_date: string
  origin: PlanOrigin
  status: PlanStatus
  created_at: string
  activity?: Activity
}

export interface ActivityLog {
  id: string
  user_id: string
  activity_id: string
  daily_plan_id: string | null
  log_date: string
  started_at: string | null
  ended_at: string | null
  duration_minutes: number | null
  numeric_value: number | null
  qualitative_label: string | null
  custom_data: Record<string, unknown>
  comment: string | null
  source: string
  external_id: string | null
  created_at: string
  activity?: Activity
}

export interface Goal {
  id: string
  user_id: string
  activity_id: string
  goal_type: GoalType
  target_value: number
  active: boolean
  created_at: string
}