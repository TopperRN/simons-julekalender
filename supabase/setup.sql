-- Simons julekalender — Supabase setup
-- Run once in Supabase: SQL Editor → New query → paste → Run.
-- FIRST replace YOUR@EMAIL.COM below (in is_admin) with the email you log in to the dashboard with.

-- 1) The doors table --------------------------------------------------------
create table if not exists public.doors (
  day         int primary key check (day between 1 and 24),
  title       text,
  body        text,
  image_path  text,
  link        text check (link is null or link like 'https://%'),
  updated_at  timestamptz not null default now()
);

-- Highest door that may be opened right now, in Danish time.
create or replace function public.open_up_to() returns int
language sql stable as $$
  select case
    when extract(month from now() at time zone 'Europe/Copenhagen') = 12
      then least(extract(day from now() at time zone 'Europe/Copenhagen')::int, 24)
    when extract(month from now() at time zone 'Europe/Copenhagen') = 1
      then 24
    else 0
  end;
$$;

-- Only Simon counts as admin.
create or replace function public.is_admin() returns boolean
language sql stable as $$
  select coalesce(auth.jwt() ->> 'email', '') = 'YOUR@EMAIL.COM';
$$;

alter table public.doors enable row level security;

drop policy if exists "friends read opened doors" on public.doors;
create policy "friends read opened doors" on public.doors
  for select to anon, authenticated
  using (day <= public.open_up_to() or public.is_admin());

drop policy if exists "admin writes doors" on public.doors;
create policy "admin writes doors" on public.doors
  for all to authenticated
  using (public.is_admin()) with check (public.is_admin());

grant select on public.doors to anon, authenticated;
grant insert, update, delete on public.doors to authenticated;

-- 2) Picture storage --------------------------------------------------------
-- Public bucket: pictures are served by URL, and their names are random UUIDs,
-- so nobody can guess a picture before its door's row is handed out.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('doors', 'doors', true, 10485760, array['image/jpeg','image/png','image/gif','image/webp','image/heic','image/avif'])
on conflict (id) do update set public = true;

drop policy if exists "admin uploads pictures" on storage.objects;
create policy "admin uploads pictures" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'doors' and public.is_admin());

drop policy if exists "admin changes pictures" on storage.objects;
create policy "admin changes pictures" on storage.objects
  for update to authenticated
  using (bucket_id = 'doors' and public.is_admin());

drop policy if exists "admin deletes pictures" on storage.objects;
create policy "admin deletes pictures" on storage.objects
  for delete to authenticated
  using (bucket_id = 'doors' and public.is_admin());

-- Lets the dashboard list/remove its own files (public reads don't need this).
drop policy if exists "admin reads pictures" on storage.objects;
create policy "admin reads pictures" on storage.objects
  for select to authenticated
  using (bucket_id = 'doors' and public.is_admin());
