-- Ensure new radio records receive an id automatically without changing existing ids.
CREATE SEQUENCE IF NOT EXISTS public.irratia_id_seq;

SELECT setval(
  'public.irratia_id_seq',
  COALESCE((SELECT MAX(id)::bigint FROM public.irratia), 0) + 1,
  false
);

ALTER TABLE public.irratia
  ALTER COLUMN id SET DEFAULT nextval('public.irratia_id_seq');

ALTER SEQUENCE public.irratia_id_seq
  OWNED BY public.irratia.id;

GRANT USAGE, SELECT ON SEQUENCE public.irratia_id_seq TO authenticated;
