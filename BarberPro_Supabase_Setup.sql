-- شغّل هذا في Supabase SQL Editor بعد كود الجداول السابق
create table if not exists public.barber_data (
 id integer primary key check (id = 1),
 data jsonb not null default '{"employees":[],"sales":[],"items":[],"payments":[],"stockMoves":[]}'::jsonb,
 updated_by uuid references auth.users(id),
 updated_at timestamptz not null default now()
);
alter table public.barber_data enable row level security;
drop policy if exists "Staff read barber data" on public.barber_data;
create policy "Staff read barber data" on public.barber_data for select to authenticated
using (public.current_user_role() in ('admin','cashier'));
drop policy if exists "Staff write barber data" on public.barber_data;
create policy "Staff write barber data" on public.barber_data for insert to authenticated
with check (public.current_user_role() in ('admin','cashier') and updated_by = (select auth.uid()));
drop policy if exists "Staff update barber data" on public.barber_data;
create policy "Staff update barber data" on public.barber_data for update to authenticated
using (public.current_user_role() in ('admin','cashier'))
with check (public.current_user_role() in ('admin','cashier') and updated_by = (select auth.uid()));
