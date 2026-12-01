-- SICC-FRT secure member deletion RPC
-- Run this entire script in Supabase SQL Editor.
-- Only an authenticated SICC-FRT administrator can delete a member profile.
create or replace function public.admin_delete_sicc_frt_member(target_member_id bigint)
returns bigint
language plpgsql
security definer
set search_path = ''
as $$
declare
  deleted_id bigint;
begin
  if not exists (
    select 1 from public.admins
    where user_id = (select auth.uid())
  ) then
    raise exception 'Administrator access required to delete member records.'
      using errcode = '42501';
  end if;

  delete from public.members
  where id = target_member_id
  returning id into deleted_id;

  return deleted_id;
end;
$$;

revoke all on function public.admin_delete_sicc_frt_member(bigint) from public;
grant execute on function public.admin_delete_sicc_frt_member(bigint) to authenticated;
