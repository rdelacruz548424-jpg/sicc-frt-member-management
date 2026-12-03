-- SICC-FRT member position and detailed incident report fields
-- Run in Supabase SQL Editor. Existing member_reports columns are retained.
alter table public.members
  add column if not exists position text;

alter table public.member_reports
  add column if not exists incident_time time,
  add column if not exists date_reported date,
  add column if not exists time_reported time,
  add column if not exists response_time time,
  add column if not exists incident_type text,
  add column if not exists affected_person text,
  add column if not exists affected_age text,
  add column if not exists affected_sex text,
  add column if not exists affected_affiliation text,
  add column if not exists affected_contact text,
  add column if not exists other_persons text,
  add column if not exists responding_personnel text,
  add column if not exists first_aid_provided text,
  add column if not exists other_actions text,
  add column if not exists disposition text,
  add column if not exists witness_one text,
  add column if not exists witness_two text,
  add column if not exists supporting_evidence text,
  add column if not exists prepared_by text,
  add column if not exists preparer_position text,
  add column if not exists attestation text;

-- Keep member-owned position updates scoped to their own row.
-- Review existing members RLS policies before enabling this policy if a similar
-- update policy already exists.
do $$
begin
  if not exists (
    select 1 from pg_policies
    where schemaname='public' and tablename='members'
      and policyname='Members update own position'
  ) then
    create policy "Members update own position"
      on public.members for update to authenticated
      using (user_id = auth.uid())
      with check (user_id = auth.uid());
  end if;
end $$;
