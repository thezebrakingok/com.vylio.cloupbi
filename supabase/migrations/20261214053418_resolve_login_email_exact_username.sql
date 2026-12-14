-- P3: coincidencia exacta por nombre de usuario (guardado en minúsculas).
-- La app solo llama a esta función si el identificador NO contiene '@';
-- si el usuario escribe un correo, inicia sesión directo con él.
create or replace function public.resolve_login_email(identifier text)
returns text
language sql
security definer
set search_path = public, auth
as $$
  select u.email
  from auth.users u
  join public.profiles p on p.id = u.id
  where p.username = lower(trim(identifier))
  limit 1;
$$;

revoke execute on function public.resolve_login_email(text) from public;
grant execute on function public.resolve_login_email(text) to anon, authenticated;
