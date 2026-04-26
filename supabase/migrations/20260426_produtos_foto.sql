-- Adiciona coluna foto_url à tabela produtos_casa_racao
ALTER TABLE public.produtos_casa_racao ADD COLUMN IF NOT EXISTS foto_url text;

-- Cria o bucket público para fotos de produtos
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
  'produtos-fotos',
  'produtos-fotos',
  true,
  5242880,
  ARRAY['image/jpeg', 'image/png', 'image/webp']
)
ON CONFLICT (id) DO NOTHING;

CREATE POLICY "produtos_fotos_public_read"
ON storage.objects FOR SELECT TO public
USING (bucket_id = 'produtos-fotos');

CREATE POLICY "produtos_fotos_auth_insert"
ON storage.objects FOR INSERT TO authenticated
WITH CHECK (bucket_id = 'produtos-fotos');

CREATE POLICY "produtos_fotos_auth_update"
ON storage.objects FOR UPDATE TO authenticated
USING (bucket_id = 'produtos-fotos');

CREATE POLICY "produtos_fotos_auth_delete"
ON storage.objects FOR DELETE TO authenticated
USING (bucket_id = 'produtos-fotos');
