-- 🛒 Wspólna lista zakupów — tabele i uprawnienia (wklej w SQL Editor w Supabase i kliknij Run)
-- Bezpieczeństwo: tabela jest dostępna dla każdego, kto zna link do aplikacji (klucz publishable/anon).
-- To jest wspólna lista zakupów — nie trzymaj w niej wrażliwych danych.

create table if not exists public.items (
  id        text primary key,
  name      text not null,
  qty       integer not null default 1,
  done      boolean not null default false,
  by        text,
  by_name   text,
  at        bigint not null default (extract(epoch from now()) * 1000)
);

alter table public.items enable row level security;

drop policy if exists "items_select" on public.items;
create policy "items_select" on public.items for select to anon using (true);

drop policy if exists "items_insert" on public.items;
create policy "items_insert" on public.items for insert to anon with check (true);

drop policy if exists "items_update" on public.items;
create policy "items_update" on public.items for update to anon using (true) with check (true);

drop policy if exists "items_delete" on public.items;
create policy "items_delete" on public.items for delete to anon using (true);

grant select, insert, update, delete on public.items to anon;

alter publication supabase_realtime add table public.items;
