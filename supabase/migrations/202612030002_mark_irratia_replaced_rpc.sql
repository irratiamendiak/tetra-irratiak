CREATE OR REPLACE FUNCTION public.mark_irratia_replaced(
  p_tei text,
  p_selected_id bigint,
  p_new_id bigint
)
RETURNS integer
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  affected integer;
BEGIN
  IF auth.uid() IS NULL THEN
    RAISE EXCEPTION 'Authentication required';
  END IF;

  UPDATE public.irratia
  SET sustituido = true,
      sustituido_por_id = p_new_id
  WHERE id <> p_new_id
    AND COALESCE(sustituido, false) = false
    AND (
      (p_selected_id IS NOT NULL AND id = p_selected_id)
      OR
      (NULLIF(BTRIM(p_tei), '') IS NOT NULL
       AND UPPER(BTRIM(COALESCE(tei, ''))) = UPPER(BTRIM(p_tei)))
    );

  GET DIAGNOSTICS affected = ROW_COUNT;
  RETURN affected;
END;
$$;

REVOKE ALL ON FUNCTION public.mark_irratia_replaced(text, bigint, bigint) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.mark_irratia_replaced(text, bigint, bigint) TO authenticated;
