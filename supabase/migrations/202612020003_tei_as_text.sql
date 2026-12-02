-- TEI identifiers can contain letters and leading zeroes, so they must be stored as text.
ALTER TABLE public.irratia
ALTER COLUMN tei TYPE text
USING tei::text;
