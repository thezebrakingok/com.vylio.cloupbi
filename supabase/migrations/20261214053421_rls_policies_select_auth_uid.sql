-- P4: evaluar auth.uid() una sola vez por consulta, misma semántica.
alter policy profiles_insert_self on public.profiles with check (id = (select auth.uid()));
alter policy profiles_update_self on public.profiles using (id = (select auth.uid())) with check (id = (select auth.uid()));

alter policy posts_insert_self on public.posts with check (author_id = (select auth.uid()));
alter policy posts_update_self on public.posts using (author_id = (select auth.uid())) with check (author_id = (select auth.uid()));
alter policy posts_delete_self on public.posts using (author_id = (select auth.uid()));

alter policy likes_insert_self on public.post_likes with check (user_id = (select auth.uid()));
alter policy likes_delete_self on public.post_likes using (user_id = (select auth.uid()));

alter policy comments_insert_self on public.comments with check (author_id = (select auth.uid()));
alter policy comments_update_self on public.comments using (author_id = (select auth.uid())) with check (author_id = (select auth.uid()));
alter policy comments_delete_self on public.comments using (author_id = (select auth.uid()));

alter policy follows_insert_self on public.follows with check (follower_id = (select auth.uid()));
alter policy follows_delete_self on public.follows using (follower_id = (select auth.uid()));

alter policy notifications_select_recipient on public.notifications using (recipient_id = (select auth.uid()));
alter policy notifications_update_recipient on public.notifications using (recipient_id = (select auth.uid())) with check (recipient_id = (select auth.uid()));

alter policy stories_insert_self on public.stories with check (author_id = (select auth.uid()));
alter policy stories_delete_self on public.stories using (author_id = (select auth.uid()));
