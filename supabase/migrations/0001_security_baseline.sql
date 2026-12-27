-- MinaGram : profils privés et médias privés par défaut.
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username text unique,
  display_name text,
  avatar_path text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint username_format check (
    username is null or username ~ '^[a-zA-Z0-9_]{3,24}$'
  )
);

create unique index if not exists profiles_username_lower_unique
on public.profiles (lower(username)) where username is not null;

alter table public.profiles enable row level security;
alter table public.profiles force row level security;

revoke all on table public.profiles from anon;
revoke all on table public.profiles from authenticated;
grant select, insert, update, delete on public.profiles to authenticated;

drop policy if exists "profile_select_own" on public.profiles;
create policy "profile_select_own"
on public.profiles for select to authenticated
using (auth.uid() = id);

drop policy if exists "profile_insert_own" on public.profiles;
create policy "profile_insert_own"
on public.profiles for insert to authenticated
with check (auth.uid() = id);

drop policy if exists "profile_update_own" on public.profiles;
create policy "profile_update_own"
on public.profiles for update to authenticated
using (auth.uid() = id)
with check (auth.uid() = id);

drop policy if exists "profile_delete_own" on public.profiles;
create policy "profile_delete_own"
on public.profiles for delete to authenticated
using (auth.uid() = id);

insert into storage.buckets (id, name, public)
values ('private-media', 'private-media', false)
on conflict (id) do update set public = false;

drop policy if exists "private_media_read_own" on storage.objects;
create policy "private_media_read_own"
on storage.objects for select to authenticated
using (bucket_id = 'private-media'
  and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "private_media_insert_own" on storage.objects;
create policy "private_media_insert_own"
on storage.objects for insert to authenticated
with check (bucket_id = 'private-media'
  and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "private_media_update_own" on storage.objects;
create policy "private_media_update_own"
on storage.objects for update to authenticated
using (bucket_id = 'private-media'
  and (storage.foldername(name))[1] = auth.uid()::text)
with check (bucket_id = 'private-media'
  and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "private_media_delete_own" on storage.objects;
create policy "private_media_delete_own"
on storage.objects for delete to authenticated
using (bucket_id = 'private-media'
  and (storage.foldername(name))[1] = auth.uid()::text);
