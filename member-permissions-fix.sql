-- SICC-FRT: Fix administrator permissions for adding member records
-- Run this entire script in Supabase SQL Editor.

-- Allow authenticated users to access the table at the SQL privilege level.
-- Row-level security below still restricts writes to registered administrators.
grant select, insert, update, delete on table public.members to authenticated;
grant usage, select on all sequences in schema public to authenticated;

-- Ensure the administrator policies exist and remain restricted.
drop policy if exists "Admins can read member records" on public.members;
create policy "Admins can read member records"
on public.members for select to authenticated
using (public.is_sicc_frt_admin());

drop policy if exists "Admins can insert member records" on public.members;
create policy "Admins can insert member records"
on public.members for insert to authenticated
with check (public.is_sicc_frt_admin());

drop policy if exists "Admins can update member records" on public.members;
create policy "Admins can update member records"
on public.members for update to authenticated
using (public.is_sicc_frt_admin())
with check (public.is_sicc_frt_admin());

drop policy if exists "Admins can delete member records" on public.members;
create policy "Admins can delete member records"
on public.members for delete to authenticated
using (public.is_sicc_frt_admin());

-- Verify that the current SQL role grants are present.
select
  has_table_privilege('authenticated', 'public.members', 'SELECT') as can_select_members,
  has_table_privilege('authenticated', 'public.members', 'INSERT') as can_insert_members,
  has_table_privilege('authenticated', 'public.members', 'UPDATE') as can_update_members,
  has_table_privilege('authenticated', 'public.members', 'DELETE') as can_delete_members;
