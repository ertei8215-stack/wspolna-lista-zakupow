-- 🛒 Wspólna lista zakupów + 🧊 Lodówka — tabele i uprawnienia
-- Wklej całość w Supabase → SQL Editor → New query → Run
-- 1) Lista zakupów
create table if not exists public.items (
  id text primary key,
  name text not null,
  qty integer not null default 1,
  done boolean not null default false,
  by text,
  by_name text,
  at bigint not null default (extract(epoch from now()) * 1000)
);
-- 2) Lodówka
create table if not exists public.fridge (
  id text primary key,
  name text not null,
  qty integer not null default 1,
  exp bigint,
  by text,
  by_name text,
  at bigint not null default (extract(epoch from now()) * 1000)
);
alter table public.items  enable row level security;
alter table public.fridge enable row level security;
drop policy if exists "items_select" on public.items;
create policy "items_select" on public.items for select to anon using (true);
drop policy if exists "items_insert" on public.items;
create policy "items_insert" on public.items for insert to anon with check (true);
drop policy if exists "items_update" on public.items;
create policy "items_update" on public.items for update to anon using (true) with check (true);
drop policy if exists "items_delete" on public.items;
create policy "items_delete" on public.items for delete to anon using (true);
drop policy if exists "fridge_select" on public.fridge;
create policy "fridge_select" on public.fridge for select to anon using (true);
drop policy if exists "fridge_insert" on public.fridge;
create policy "fridge_insert" on public.fridge for insert to anon with check (true);
drop policy if exists "fridge_update" on public.fridge;
create policy "fridge_update" on public.fridge for update to anon using (true) with check (true);
drop policy if exists "fridge_delete" on public.fridge;
create policy "fridge_delete" on public.fridge for delete to anon using (true);
grant select, insert, update, delete on public.items  to anon;
grant select, insert, update, delete on public.fridge to anon;
alter publication supabase_realtime add table public.items;
alter publication supabase_realtime add table public.fridge;
