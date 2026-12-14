-- Storage: límite de 10 MB y solo imágenes comunes.
-- La app sube con contentType 'image/<extensión>'; 'image/jpg' se incluye porque algunos archivos usan esa extensión.
update storage.buckets
set file_size_limit = 10485760,
    allowed_mime_types = array['image/jpeg', 'image/jpg', 'image/png', 'image/webp', 'image/gif', 'image/heic', 'image/heif']
where id = 'post-media';
