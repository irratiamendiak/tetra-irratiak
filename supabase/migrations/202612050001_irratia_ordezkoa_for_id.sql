ALTER TABLE public.irratia
ADD COLUMN IF NOT EXISTS ordezkoa_for_id bigint;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM pg_constraint
    WHERE conname = 'irratia_ordezkoa_for_id_fkey'
      AND conrelid = 'public.irratia'::regclass
  ) THEN
    ALTER TABLE public.irratia
      ADD CONSTRAINT irratia_ordezkoa_for_id_fkey
      FOREIGN KEY (ordezkoa_for_id)
      REFERENCES public.irratia(id)
      ON DELETE SET NULL;
  END IF;
END $$;

CREATE INDEX IF NOT EXISTS irratia_ordezkoa_for_id_idx
  ON public.irratia(ordezkoa_for_id);
