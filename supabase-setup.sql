-- Liegestütz-Challenge 2027 – Datenbank einrichten
-- In Supabase: links "SQL Editor" → "New query" → alles einfügen → "Run"

create table if not exists public.logs (
  id         uuid primary key default gen_random_uuid(),
  person     text not null check (person in ('johann', 'christopher')),
  amount     integer not null check (amount between 1 and 500),
  created_at timestamptz not null default now()
);

create index if not exists logs_created_at_idx on public.logs (created_at);

-- Zugriff für die App (ohne Login, nur ihr zwei kennt den Link)
alter table public.logs enable row level security;

drop policy if exists "lesen"     on public.logs;
drop policy if exists "eintragen" on public.logs;
drop policy if exists "aendern"   on public.logs;
drop policy if exists "loeschen"  on public.logs;

create policy "lesen"     on public.logs for select using (true);
create policy "eintragen" on public.logs for insert with check (true);
create policy "aendern"   on public.logs for update using (true) with check (true);
create policy "loeschen"  on public.logs for delete using (true);

-- Tabelle für die App freigeben
grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on public.logs to anon, authenticated;

-- Live-Updates einschalten (damit der Stand sofort beim anderen auftaucht)
alter publication supabase_realtime add table public.logs;


-- ------------------------------------------------------------
-- Vor dem Start am 1.1.2027 alle Test-Einträge löschen:
-- (die zwei Striche vor der nächsten Zeile entfernen und nur diese Zeile ausführen)
-- delete from public.logs;
