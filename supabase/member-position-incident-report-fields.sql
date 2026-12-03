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

-- A narrowly scoped function lets an authenticated member update only their
-- own position without granting broad UPDATE access to the members row.
create or replace function public.set_member_position(new_position text)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if auth.uid() is null then
    raise exception 'Authentication required';
  end if;
  update public.members
     set position = nullif(trim(new_position), '')
   where user_id = auth.uid();
  if not found then
    raise exception 'Member profile not found';
  end if;
end;
$$;

revoke all on function public.set_member_position(text) from public;
grant execute on function public.set_member_position(text) to authenticated;
