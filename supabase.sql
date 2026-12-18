-- Einrichtung der Datenbank für das Haushaltsbuch.
-- In Supabase: links "SQL Editor", "New query", alles einfügen, "Run".
--
-- Die Datenbank speichert nur verschlüsselten Text. Betrag, Name und Datum
-- der Einträge sind darin nicht lesbar. Nur das Haushalts-Passwort öffnet sie.

create table if not exists public.records (
  id         text primary key,
  data       text not null,
  updated_at timestamptz not null default now()
);

create index if not exists records_updated_at_idx on public.records (updated_at);

-- Der Zeitstempel wird immer vom Server gesetzt, damit der Abgleich zuverlässig ist.
create or replace function public.records_touch() returns trigger
language plpgsql as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

drop trigger if exists records_touch on public.records;
create trigger records_touch
  before insert or update on public.records
  for each row execute function public.records_touch();

-- Zugriff nur für angemeldete Personen. Ohne Anmeldung ist die Tabelle gesperrt.
alter table public.records enable row level security;

drop policy if exists "household members only" on public.records;
create policy "household members only"
  on public.records
  for all
  to authenticated
  using (true)
  with check (true);

-- Rechte: nur angemeldete Personen dürfen die Tabelle über die API benutzen, anonyme nicht.
revoke all on public.records from anon;
grant select, insert, update, delete on public.records to authenticated;
