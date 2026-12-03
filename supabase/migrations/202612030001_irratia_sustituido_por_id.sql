ALTER TABLE public.irratia
ADD COLUMN IF NOT EXISTS sustituido_por_id bigint;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM pg_constraint
    WHERE conname = 'irratia_sustituido_por_id_fkey'
      AND conrelid = 'public.irratia'::regclass
  ) THEN
    ALTER TABLE public.irratia
      ADD CONSTRAINT irratia_sustituido_por_id_fkey
      FOREIGN KEY (sustituido_por_id)
      REFERENCES public.irratia(id)
      ON DELETE SET NULL;
  END IF;
END $$;

CREATE INDEX IF NOT EXISTS irratia_sustituido_por_id_idx
  ON public.irratia(sustituido_por_id);
