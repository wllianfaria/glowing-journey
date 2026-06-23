-- Tabela: habitos
-- Projeto: Meu Espaço
-- Módulo 1 da Trilha SQL

CREATE TABLE habitos (
  id            uuid        DEFAULT gen_random_uuid() PRIMARY KEY,
  nome          text        NOT NULL,
  emoji         text        NOT NULL DEFAULT '✅',
  sequencia     integer     NOT NULL DEFAULT 0,
  feito_hoje    boolean     NOT NULL DEFAULT false,
  ultimo_feito  date,
  criado_em     timestamptz NOT NULL DEFAULT now()
);

INSERT INTO habitos (nome, emoji, sequencia) VALUES
  ('Meditação',   '🧘', 3),
  ('Alongamento', '🤸', 5),
  ('Leitura',     '📚', 4),
  ('Beber água',  '💧', 8),
  ('Devocional',  '🙏', 0),
  ('Caminhada',   '🚶', 0);
