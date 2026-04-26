-- Adiciona coluna de horário da venda
ALTER TABLE public.vendas ADD COLUMN IF NOT EXISTS hora_venda time;
