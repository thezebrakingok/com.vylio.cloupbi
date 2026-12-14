-- P5: índices para claves foráneas sin cobertura.
create index if not exists post_likes_user_id_idx on public.post_likes (user_id);
create index if not exists comments_author_id_idx on public.comments (author_id);
create index if not exists follows_following_id_idx on public.follows (following_id);
create index if not exists notifications_actor_id_idx on public.notifications (actor_id);
create index if not exists notifications_post_id_idx on public.notifications (post_id);
create index if not exists stories_author_id_idx on public.stories (author_id);
