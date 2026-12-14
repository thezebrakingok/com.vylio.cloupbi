# Supabase en CloUP BI

El proyecto usa `supabase_flutter` y recibe la configuración en tiempo de compilación. Las claves no se guardan en GitHub.

## Compilar localmente

```bash
flutter pub get
flutter run --dart-define-from-file=/home/ubuntu/.config/vylio/supabase.dart-defines.json
flutter build apk --dart-define-from-file=/home/ubuntu/.config/vylio/supabase.dart-defines.json
```

El APK release se compila con `flutter build apk --release --dart-define-from-file=...` y requiere la firma privada local configurada en `android/key.properties`. Ese archivo, el keystore y sus contraseñas nunca se suben al repositorio.

Para otros equipos, copiá `supabase.defines.example.json` a un archivo local privado y completá `SUPABASE_URL` y `SUPABASE_ANON_KEY` o `SUPABASE_PUBLISHABLE_KEY` según la clave pública disponible en el panel de Supabase. No subas ese archivo al repositorio.

## Autenticación real

El registro solicita **nombre de usuario, correo y contraseña**. El inicio de sesión acepta el correo o el nombre de usuario junto con la contraseña. La resolución de usuario se realiza mediante la función `resolve_login_email` en Supabase.

Cada perfil se relaciona con `auth.users.id`; las publicaciones, comentarios, follows, Stories y cambios de perfil usan ese mismo ID. Si se cambia el nombre de usuario, se actualiza la fila del mismo ID y el acceso continúa funcionando con el nuevo usuario. `ensure_current_profile` repara perfiles antiguos que pudieran faltar.

Si el proyecto tiene activa la confirmación de correo, el registro crea la cuenta pero requiere confirmar el correo antes del primer acceso. La app ahora cambia automáticamente a la pantalla de inicio de sesión y muestra ese estado.

## Recuperación de contraseña

`resetPasswordForEmail` usa el redirect `com.vylio.cloupbi://reset-password` (en web, el origen de la página). Ese valor debe estar en **Supabase > Authentication > URL Configuration > Redirect URLs**. Al abrir el enlace, la app recibe el evento `passwordRecovery` y muestra la pantalla "Nueva contraseña". El `AndroidManifest.xml` declara el intent-filter correspondiente.

## Likes del feed

El feed trae el conteo con `post_likes(count)` (embed de PostgREST) y una segunda consulta a `post_likes` filtrada por `user_id` del usuario actual para marcar los posts que ya le gustaron. Requiere que `post_likes` tenga una política SELECT que permita leer todos los likes a usuarios autenticados.

## Publicaciones reales

El feed no contiene historias, tendencias ni posts de ejemplo. Una publicación puede tener texto de hasta 500 caracteres y una imagen seleccionada desde el dispositivo. Las imágenes se suben al bucket público `post-media` con rutas separadas por usuario y las tablas mantienen RLS.

## Esquema inicial creado

- `profiles`: perfil público asociado a `auth.users`.
- `posts`: publicaciones de hasta 500 caracteres.
- `post_likes`: likes únicos por usuario y publicación.
- `comments`: comentarios.
- `follows`: relaciones de seguimiento.
- `notifications`: eventos de interacción.

Todas las tablas tienen **Row Level Security** habilitado. Las operaciones de escritura exigen un usuario autenticado y solo permiten modificar recursos propios.

La migración aplicada en el proyecto Supabase se llama `create_cloupbi_social_schema`.

También se aplicaron `create_social_notification_triggers`, `enable_username_login_and_post_storage`, `add_stories_profile_and_post_management` y `harden_auth_profile_identity_flow`.
