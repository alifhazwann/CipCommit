-- CipCommit: jalankan sekali dalam Supabase → SQL Editor → Run
create table if not exists public.cc_items (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  data jsonb not null,
  u bigint not null default 0,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
alter table public.cc_items enable row level security;
grant select, insert, update, delete on public.cc_items to authenticated;
create policy "cc baca sendiri" on public.cc_items for select to authenticated using (auth.uid() = user_id);
create policy "cc tambah sendiri" on public.cc_items for insert to authenticated with check (auth.uid() = user_id);
create policy "cc ubah sendiri" on public.cc_items for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "cc padam sendiri" on public.cc_items for delete to authenticated using (auth.uid() = user_id);
