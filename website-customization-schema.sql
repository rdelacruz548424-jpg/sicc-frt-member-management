-- SICC-FRT website customization settings
-- Run this migration in Supabase SQL Editor after schema.sql.
create table if not exists public.site_settings (
  id integer primary key check (id = 1),
  site_title text not null default 'SICC — FIRST RESPONSE TEAM',
  tagline text not null default 'READY TO RESPOND. COMMITTED TO SERVE.',
  hero_title text not null default 'Prepared to respond. Ready to serve.',
  hero_description text not null default 'The SICC — First Response Team is committed to campus safety through emergency preparedness, first aid assistance, disaster awareness, and responsive service to the college community.',
  logo_url text,
  favicon_url text,
  primary_color text not null default '#a92f25' check (primary_color ~ '^#[0-9A-Fa-f]{6}$'),
  accent_color text not null default '#f08a3c' check (accent_color ~ '^#[0-9A-Fa-f]{6}$'),
  layout_width text not null default '1160px' check (layout_width in ('1000px','1160px','1320px')),
  show_about boolean not null default true,
  show_members boolean not null default true,
  show_activities boolean not null default true,
  show_gallery boolean not null default true,
  show_announcements boolean not null default true,
  show_contact boolean not null default true,
  updated_at timestamptz not null default now()
);

alter table public.site_settings
  add column if not exists school_logo_url text,
  add column if not exists pads_logo_url text;

insert into public.site_settings (id) values (1)
on conflict (id) do nothing;

alter table public.site_settings enable row level security;

drop policy if exists "Public can read website settings" on public.site_settings;
create policy "Public can read website settings"
on public.site_settings for select
to anon, authenticated
using (true);

drop policy if exists "Admins can insert website settings" on public.site_settings;
create policy "Admins can insert website settings"
on public.site_settings for insert
to authenticated
with check (public.is_sicc_frt_admin());

drop policy if exists "Admins can update website settings" on public.site_settings;
create policy "Admins can update website settings"
on public.site_settings for update
to authenticated
using (public.is_sicc_frt_admin())
with check (public.is_sicc_frt_admin());

grant select on public.site_settings to anon, authenticated;
grant insert, update on public.site_settings to authenticated;
