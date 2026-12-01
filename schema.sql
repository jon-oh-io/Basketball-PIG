-- Office PIG: Supabase schema (project "office-pig" in jon-oh-io's Org).
-- Anyone with the page can read and add games and players. Nobody can edit or delete
-- through the public key: fix mistakes in the Supabase Table Editor.

create table public.players (
  name text primary key check (char_length(name) between 1 and 30 and name = btrim(name)),
  created_at timestamptz not null default now()
);
create unique index players_name_ci on public.players (lower(name));

create table public.games (
  id bigint generated always as identity primary key,
  played_on date not null,
  winner text not null references public.players (name),
  letters smallint not null check (letters between 0 and 2),   -- winner's letters at the end: 0 clean, 1 P, 2 P-I
  losers text[] not null check (cardinality(losers) between 1 and 20 and not (winner = any (losers))),
  created_at timestamptz not null default now()
);
create index games_order on public.games (played_on, id);

alter table public.players enable row level security;
alter table public.games enable row level security;

create policy "anyone can read players" on public.players for select to anon, authenticated using (true);
create policy "anyone can add players" on public.players for insert to anon, authenticated
  with check (char_length(name) between 1 and 30);

create policy "anyone can read games" on public.games for select to anon, authenticated using (true);
create policy "anyone can add games" on public.games for insert to anon, authenticated
  with check (
    played_on between date '2026-01-01' and current_date + 1
    and losers <@ (select array_agg(p.name) from public.players p)
  );

grant select, insert on public.players, public.games to anon, authenticated;

insert into public.players (name) values
  ('Jon'), ('Jimmy'), ('Josh'), ('Cole'), ('Austin'), ('Creed'),
  ('Charlie'), ('Ron'), ('Lucas'), ('Drew'), ('Kyle'), ('Landen');
