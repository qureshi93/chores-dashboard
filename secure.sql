-- Run AFTER creating the two users. Removes anonymous access; only signed-in users can use the tables.
drop policy if exists "open tasks" on tasks;
drop policy if exists "open log" on log;
revoke all on public.tasks from anon;
revoke all on public.log from anon;

grant usage on schema public to authenticated;
grant select, insert, update, delete on public.tasks to authenticated;
grant select, insert, update, delete on public.log to authenticated;
grant usage, select on all sequences in schema public to authenticated;

create policy "members tasks" on tasks for all to authenticated using (true) with check (true);
create policy "members log" on log for all to authenticated using (true) with check (true);
