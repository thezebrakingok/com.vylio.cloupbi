-- P2: las funciones de trigger/internas no deben poder llamarse por RPC.
-- Los triggers siguen funcionando: Postgres no exige EXECUTE al disparar un trigger.
revoke execute on function public.handle_new_user() from public, anon, authenticated;
revoke execute on function public.notify_post_like() from public, anon, authenticated;
revoke execute on function public.notify_post_comment() from public, anon, authenticated;
revoke execute on function public.notify_follow() from public, anon, authenticated;
revoke execute on function public.rls_auto_enable() from public, anon, authenticated;

-- ensure_current_profile: solo usuarios con sesión.
revoke execute on function public.ensure_current_profile() from public, anon;
grant execute on function public.ensure_current_profile() to authenticated;

-- is_username_available y resolve_login_email siguen disponibles para anon (registro y login por usuario).
grant execute on function public.is_username_available(text) to anon, authenticated;
grant execute on function public.resolve_login_email(text) to anon, authenticated;
