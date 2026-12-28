-- Run once in Supabase: SQL Editor > New query > paste > Run

create table if not exists tasks (
  id bigint generated always as identity primary key,
  text text not null,
  done_by text,
  done_at timestamptz,
  created_at timestamptz not null default now()
);

create table if not exists log (
  id bigint generated always as identity primary key,
  task_text text not null,
  person text not null,
  action text not null check (action in ('completed', 'unticked')),
  at timestamptz not null default now()
);

-- Anyone with the page link can read/write (no login). Fine for a family chore list.
alter table tasks enable row level security;
alter table log enable row level security;
create policy "open tasks" on tasks for all to anon using (true) with check (true);
create policy "open log" on log for all to anon using (true) with check (true);

-- Live updates between devices
alter publication supabase_realtime add table tasks;
alter publication supabase_realtime add table log;

insert into tasks (text) values
  ('Clean out the boxes next to the play gym'),
  ('Fix all of Mahad''s clothes'),
  ('Clean the computer table and remaining boxes');
