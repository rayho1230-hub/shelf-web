-- Run once in Supabase: SQL Editor -> New query -> paste -> Run.
create table public.books (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  title text not null,
  author text default '',
  cover text default '',
  path text not null,
  size bigint default 0,
  added_at timestamptz default now(),
  cfi text default '',
  pct real default 0,
  updated_at timestamptz default now(),
  device text default '',
  device_name text default ''
);
alter table public.books enable row level security;
create policy "own books" on public.books for all using (user_id = auth.uid()) with check (user_id = auth.uid());
alter publication supabase_realtime add table public.books;

insert into storage.buckets (id, name, public, file_size_limit)
values ('books', 'books', false, 52428800) on conflict (id) do nothing;
create policy "read own files"   on storage.objects for select to authenticated using (bucket_id = 'books' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "upload own files" on storage.objects for insert to authenticated with check (bucket_id = 'books' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "delete own files" on storage.objects for delete to authenticated using (bucket_id = 'books' and (storage.foldername(name))[1] = auth.uid()::text);

-- Allow signed-in users to use the table through the API (row-level security still limits them to their own rows).
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.books to authenticated;
