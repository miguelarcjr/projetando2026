-- Migration: Tabela de remessas (agrupamento de serviços em lotes de cobrança)
CREATE TABLE IF NOT EXISTS public.remessas (
  id bigint PRIMARY KEY,
  username text NOT NULL,
  num text NOT NULL,
  client text NOT NULL,
  tel text DEFAULT '',
  addr text DEFAULT '',
  created text NOT NULL,
  due text DEFAULT '',
  adj numeric DEFAULT 0,
  note text DEFAULT '',
  canceled boolean DEFAULT false,
  service_ids jsonb DEFAULT '[]'::jsonb,
  payments jsonb DEFAULT '[]'::jsonb,
  updated_at timestamptz DEFAULT now()
);

CREATE INDEX IF NOT EXISTS remessas_username_idx ON public.remessas (username);

ALTER TABLE public.remessas ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Allow anon all remessas" ON public.remessas;
CREATE POLICY "Allow anon all remessas"
  ON public.remessas
  FOR ALL
  TO anon, authenticated
  USING (true)
  WITH CHECK (true);
