DO $$
DECLARE
  v_user_id uuid;
BEGIN
  SELECT id INTO v_user_id FROM auth.users LIMIT 1;

  IF v_user_id IS NULL THEN
    RAISE EXCEPTION 'Crie seu usuário em Authentication -> Users no painel do Supabase antes de rodar este seed.';
  END IF;

  -- ================= PILAR 1: DEVER =================
  INSERT INTO public.activities (user_id, name, category, pillar, appearance, fixed_days, time_mode, fields_schema, qualitative_labels, icon)
  VALUES
  (
    v_user_id, 'Estudo', 'Desenvolvimento', 'dever', 'sob_demanda', '{}', 'interval',
    '[
      {"key": "area", "label": "Área", "type": "select", "options": ["Concurso", "Inglês", "Programação"], "required": true},
      {"key": "topico", "label": "Tópico / Assunto", "type": "text", "required": false},
      {"key": "tipo", "label": "Tipo de Estudo", "type": "tags", "options": ["Teoria", "Questões/Prática", "Revisão"], "required": false}
    ]'::jsonb,
    ARRAY['Disperso', 'Normal', 'Foco alto'],
    'book-open'
  ),
  (
    v_user_id, 'Treino Físico', 'Saúde', 'dever', 'fixo', ARRAY[1, 3, 5], 'interval',
    '[
      {"key": "divisao", "label": "Divisão", "type": "select", "options": ["Treino A", "Treino B", "Treino C", "Cardio/Mobilidade"], "required": true},
      {"key": "execucao", "label": "Execução / Exercícios", "type": "textarea", "required": false},
      {"key": "alimentacao_suplemento", "label": "Pré/Pós-Treino & Alimentação", "type": "text", "required": false}
    ]'::jsonb,
    ARRAY['Leve', 'Moderado', 'Intenso', 'Exaustivo'],
    'dumbbell'
  ),
  (
    v_user_id, 'Trabalho', 'Carreira', 'dever', 'fixo', ARRAY[1, 2, 3, 4, 5], 'interval',
    '[
      {"key": "modalidade", "label": "Modalidade", "type": "select", "options": ["Remoto", "Presencial", "Híbrido"], "required": false},
      {"key": "entregas", "label": "Principais entregas", "type": "textarea", "required": false}
    ]'::jsonb,
    ARRAY['Tranquilo', 'Produtivo', 'Corrido', 'Desgastante'],
    'briefcase'
  );

  -- ================= PILAR 2: ACOMPANHAMENTO =================
  INSERT INTO public.activities (user_id, name, category, pillar, appearance, fixed_days, time_mode, is_incremental, incremental_unit, daily_target, fields_schema, qualitative_labels, icon)
  VALUES
  (
    v_user_id, 'Sono', 'Saúde', 'acompanhamento', 'fixo', ARRAY[0, 1, 2, 3, 4, 5, 6], 'interval', false, null, null,
    '[
      {"key": "acordou_noite", "label": "Acordou no meio da noite?", "type": "select", "options": ["Não", "Sim (1x)", "Sim (várias vezes)"], "required": false},
      {"key": "sensacao", "label": "Sensação ao acordar", "type": "tags", "options": ["Descansado", "Cansado", "Sonolento", "Energizado"], "required": false}
    ]'::jsonb,
    ARRAY['Quebrado', 'Razoável', 'Reparador', 'Excelente'],
    'moon'
  ),
  (
    v_user_id, 'Beber Água', 'Saúde', 'acompanhamento', 'fixo', ARRAY[0, 1, 2, 3, 4, 5, 6], 'auto', true, 'ml', 2500,
    '[]'::jsonb,
    ARRAY[]::text[],
    'droplets'
  ),
  (
    v_user_id, 'Suplementos e Vitaminas', 'Saúde', 'acompanhamento', 'fixo', ARRAY[0, 1, 2, 3, 4, 5, 6], 'auto', false, null, null,
    '[
      {"key": "substancias", "label": "Substâncias", "type": "tags", "options": ["Creatina", "Whey", "Vitamina D", "Ômega 3", "Cafeína", "Outro"], "required": true},
      {"key": "dosagem", "label": "Dosagem / Observação", "type": "text", "required": false}
    ]'::jsonb,
    ARRAY[]::text[],
    'pill'
  );

  -- ================= PILAR 3: DIÁRIO & ESTADO =================
  INSERT INTO public.activities (user_id, name, category, pillar, appearance, fixed_days, time_mode, fields_schema, qualitative_labels, icon)
  VALUES
  (
    v_user_id, 'Diário de Sonhos', 'Mente', 'diario', 'acesso_rapido', '{}', 'auto',
    '[
      {"key": "tipo_sonho", "label": "Tipo de Sonho", "type": "tags", "options": ["Normal", "Lúcido", "Semi-lúcido", "Pesadelo", "Recorrente"], "required": false},
      {"key": "metodo", "label": "Método / Técnica", "type": "select", "options": ["Nenhum", "MILD", "WILD", "Reality Check", "WBTB", "Outro"], "required": false},
      {"key": "relato", "label": "Relato do Sonho", "type": "textarea", "required": true}
    ]'::jsonb,
    ARRAY['Vago', 'Nítido', 'Hiper-realista'],
    'sparkles'
  ),
  (
    v_user_id, 'Estado Mental', 'Mente', 'diario', 'acesso_rapido', '{}', 'auto',
    '[
      {"key": "humor", "label": "Humor Geral", "type": "select", "options": ["Ótimo", "Bem", "Neutro", "Para baixo", "Irritado"], "required": true},
      {"key": "gatilho", "label": "Possível Gatilho", "type": "tags", "options": ["Trabalho", "Estudo", "Sono ruim", "Cansaço físico", "Social", "Sem motivo aparente"], "required": false}
    ]'::jsonb,
    ARRAY['Ansiedade Nenhuma', 'Ansiedade Leve', 'Ansiedade Moderada', 'Ansiedade Alta'],
    'brain'
  ),
  (
    v_user_id, 'Meditação', 'Mente', 'diario', 'acesso_rapido', '{}', 'duration',
    '[
      {"key": "tecnica", "label": "Técnica", "type": "select", "options": ["Atenção plena (Mindfulness)", "Respiração", "Guiada", "Silêncio"], "required": false}
    ]'::jsonb,
    ARRAY['Mente agitada', 'Equilibrado', 'Profundo'],
    'wind'
  );

  -- ================= PILAR 4: LAZER & ACERVO =================
  INSERT INTO public.activities (user_id, name, category, pillar, appearance, fixed_days, time_mode, fields_schema, qualitative_labels, icon)
  VALUES
  (
    v_user_id, 'Filmes & Eventos', 'Cultura', 'lazer', 'sob_demanda', '{}', 'auto',
    '[
      {"key": "tipo", "label": "Tipo", "type": "select", "options": ["Filme", "Evento Esportivo / Luta (UFC, WWE)", "Documentário/Especial"], "required": true},
      {"key": "titulo", "label": "Título / Evento", "type": "text", "required": true},
      {"key": "plataforma", "label": "Plataforma", "type": "select", "options": ["Cinema", "Stremio/Local", "Netflix", "Prime", "Max", "UFC Fight Pass", "Outro"], "required": false},
      {"key": "genero", "label": "Gênero / Categoria", "type": "tags", "options": ["Ação", "Drama", "Ficção Científica", "Suspense", "Comédia", "MMA", "Pro-Wrestling", "Outro"], "required": false}
    ]'::jsonb,
    ARRAY['Não curti', 'Passatempo', 'Muito bom', 'Favorito'],
    'film'
  ),
  (
    v_user_id, 'Escutar Álbuns', 'Música', 'lazer', 'sob_demanda', '{}', 'auto',
    '[
      {"key": "album", "label": "Nome do Álbum", "type": "text", "required": true},
      {"key": "artista", "label": "Artista / Banda", "type": "text", "required": true},
      {"key": "genero", "label": "Gênero Musical", "type": "text", "required": false},
      {"key": "audicao", "label": "Audição", "type": "select", "options": ["Primeira vez", "Reouvindo"], "required": false}
    ]'::jsonb,
    ARRAY['Não curti', 'Bom', 'Muito bom', 'Obra-prima'],
    'disc'
  ),
  (
    v_user_id, 'Tocar Violão', 'Música', 'lazer', 'sob_demanda', '{}', 'duration',
    '[
      {"key": "foco", "label": "Foco da sessão", "type": "tags", "options": ["Músicas/Repertório", "Técnica/Escalas", "Improviso", "Tirando de ouvido"], "required": false},
      {"key": "musicas", "label": "Músicas praticadas", "type": "text", "required": false}
    ]'::jsonb,
    ARRAY['Soltando os dedos', 'Bom treino', 'Fluindo muito bem'],
    'music'
  ),
  (
    v_user_id, 'Leitura', 'Cultura', 'lazer', 'sob_demanda', '{}', 'duration',
    '[
      {"key": "formato", "label": "Formato", "type": "select", "options": ["Livro", "Artigo / Site"], "required": true},
      {"key": "titulo", "label": "Título", "type": "text", "required": true},
      {"key": "autor_fonte", "label": "Autor ou Fonte/Site", "type": "text", "required": false},
      {"key": "progresso", "label": "Progresso (ex: Pág. 45-70)", "type": "text", "required": false},
      {"key": "tema", "label": "Tema", "type": "text", "required": false}
    ]'::jsonb,
    ARRAY['Leitura leve', 'Interessante', 'Essencial'],
    'book'
  ),
  (
    v_user_id, 'Jogos no PC', 'Games', 'lazer', 'sob_demanda', '{}', 'interval',
    '[
      {"key": "jogo", "label": "Nome do Jogo", "type": "text", "required": true},
      {"key": "modo", "label": "Modo", "type": "select", "options": ["Singleplayer", "Competitivo / Multiplayer", "Coop"], "required": true},
      {"key": "status_sp", "label": "Status (Singleplayer)", "type": "select", "options": ["N/A", "Jogando", "Zerado", "Pausado"], "required": false},
      {"key": "saldo_comp", "label": "Saldo / Desempenho", "type": "text", "required": false}
    ]'::jsonb,
    ARRAY['Estressante', 'Divertido', 'Viciante / Épico'],
    'gamepad-2'
  );
END $$;