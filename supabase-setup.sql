-- IG meta-syn poll 2027: run once in Supabase > SQL Editor.
-- Create the project in region "Central EU (Frankfurt)".
-- The public page can only INSERT. Nobody can read rows with the public key;
-- you read them in the Supabase dashboard (Table editor > Export CSV).

create table public.responses (
  id         bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  lang       text check (lang in ('de','en')),
  answers    jsonb not null
);

-- Contact details for the screening-partner pool, kept apart from the answers
-- (no shared id, so answers stay anonymous).
create table public.contacts (
  id         bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name       text check (char_length(name) <= 120),
  email      text not null check (char_length(email) <= 200),
  field      text check (char_length(field) <= 200),
  lang       text check (lang in ('de','en'))
);

alter table public.responses enable row level security;
alter table public.contacts  enable row level security;

create policy "anyone can submit" on public.responses
  for insert to anon with check (pg_column_size(answers) < 20000);
create policy "anyone can join pool" on public.contacts
  for insert to anon with check (true);

grant insert on public.responses, public.contacts to anon;

-- No select/update/delete policies: the anon key cannot read or change anything.
