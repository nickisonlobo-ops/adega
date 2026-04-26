-- Adiciona coluna forma_pagamento à tabela vendas
ALTER TABLE public.vendas ADD COLUMN IF NOT EXISTS forma_pagamento text;
