-- Constellation: the database. Run once in the Supabase SQL Editor.
-- Demo rules: anyone can read and join a room. Use a fresh project for events, and keep nothing private in it.

create table if not exists people (
  id uuid primary key default gen_random_uuid(),
  room text not null default 'demo',
  name text not null check (char_length(name) between 1 and 24),
  building text check (char_length(building) <= 60),
  stuck text not null,
  helps text[] not null default '{}',
  created_at timestamptz not null default now()
);

create table if not exists meets (
  id uuid primary key default gen_random_uuid(),
  room text not null default 'demo',
  a uuid references people(id) on delete cascade,
  b uuid references people(id) on delete cascade,
  created_at timestamptz not null default now(),
  unique (a, b)
);

alter table people enable row level security;
alter table meets enable row level security;
create policy "anyone can read people" on people for select using (true);
create policy "anyone can join" on people for insert with check (true);
create policy "anyone can read meets" on meets for select using (true);
create policy "anyone can meet" on meets for insert with check (true);

-- so the big screen updates the moment someone joins or meets
alter publication supabase_realtime add table people, meets;
