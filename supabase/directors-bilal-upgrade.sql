-- Run in Supabase SQL Editor for an existing director accounts table.
begin;

alter table public.finance_director_entries
  drop constraint if exists finance_director_entries_director_check,
  add constraint finance_director_entries_director_check
    check (director in ('arfat', 'khalid', 'bilal'));

commit;
