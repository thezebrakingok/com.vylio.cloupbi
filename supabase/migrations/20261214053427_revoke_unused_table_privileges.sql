-- P6: quitar privilegios que la API no usa.
revoke truncate, references, trigger on all tables in schema public from anon, authenticated;
-- La app solo lee Stories con sesión iniciada (fetchStories exige usuario actual).
revoke all on public.stories from anon;
