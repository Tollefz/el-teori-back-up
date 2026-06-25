-- Add structured lesson document columns (pilot: document_v2 pipeline)
-- Reversible: columns are additive; legacy content TEXT remains for unmigrated lessons.

ALTER TABLE public.lessons
  ADD COLUMN IF NOT EXISTS content_document JSONB,
  ADD COLUMN IF NOT EXISTS search_text TEXT,
  ADD COLUMN IF NOT EXISTS content_hash TEXT;

COMMENT ON COLUMN public.lessons.content_document IS
  'Structured lesson body (schema v2): sections with typed blocks. Authoritative when content_format=document_v2.';

COMMENT ON COLUMN public.lessons.search_text IS
  'Plain-text extract of content_document for search/export. Generated at import.';

COMMENT ON COLUMN public.lessons.content_hash IS
  'SHA-256 of content_document JSON for change detection and cache invalidation.';

CREATE INDEX IF NOT EXISTS idx_lessons_content_document
  ON public.lessons USING GIN (content_document);

CREATE INDEX IF NOT EXISTS idx_lessons_search_text
  ON public.lessons USING GIN (to_tsvector('simple', coalesce(search_text, '')));
