-- Bring Hope Home — Supabase setup
-- Run this once in the Supabase SQL editor (Dashboard -> SQL Editor -> New query).

-- ============================================================
-- 1. SIGNATURES
-- ============================================================

create table if not exists signatures (
  id          bigint generated always as identity primary key,
  created_at  timestamptz not null default now(),
  name        text not null,
  email       text not null,
  city        text,
  comment     text,
  is_public   boolean not null default false
);

-- A signature's public face: first name, last initial, city. Nothing else.
-- e.g. "Prince M."  /  "South Bend, IN"
create or replace view public_signers as
  select
    id,
    created_at,
    case
      when position(' ' in trim(name)) > 0
        then split_part(trim(name), ' ', 1) || ' ' ||
             upper(left(split_part(trim(name), ' ', array_length(string_to_array(trim(name), ' '), 1)), 1)) || '.'
      else trim(name)
    end as display_name,
    city
  from signatures
  where is_public = true;

-- The count includes everyone, public or not.
create or replace view signature_count as
  select count(*)::int as total from signatures;

-- ============================================================
-- 2. MESSAGES OF SUPPORT
-- ============================================================

create table if not exists messages (
  id          bigint generated always as identity primary key,
  created_at  timestamptz not null default now(),
  name        text not null,
  body        text not null,
  approved    boolean not null default false
);

-- Only messages you have approved are ever readable.
create or replace view public_messages as
  select id, created_at, name, body
  from messages
  where approved = true;

-- ============================================================
-- 3. SECURITY
-- ============================================================
-- The anon key is public — it ships inside index.html and anyone can read it.
-- These policies are what keep the data safe. Do not skip this section.

alter table signatures enable row level security;
alter table messages   enable row level security;

-- Anonymous visitors may ADD a signature or a message. That is all.
-- They cannot read, edit, or delete the underlying tables.
drop policy if exists "anyone can sign" on signatures;
create policy "anyone can sign" on signatures
  for insert to anon with check (true);

drop policy if exists "anyone can post a message" on messages;
create policy "anyone can post a message" on messages
  for insert to anon with check (true);

-- Reading happens only through the views above, which filter to
-- approved / opted-in rows and strip out emails entirely.
grant select on public_signers   to anon;
grant select on signature_count  to anon;
grant select on public_messages  to anon;

-- Views run with the permissions of their creator, so they need this
-- to see through RLS on the base tables.
alter view public_signers   set (security_invoker = false);
alter view signature_count  set (security_invoker = false);
alter view public_messages  set (security_invoker = false);

-- ============================================================
-- 4. APPROVING MESSAGES
-- ============================================================
-- New messages arrive with approved = false and are invisible on the site.
-- To read what is waiting, in the SQL editor:
--
--     select id, created_at, name, body from messages
--     where approved = false order by created_at desc;
--
-- To publish one:
--
--     update messages set approved = true where id = 12;
--
-- To publish everything currently waiting:
--
--     update messages set approved = true where approved = false;
--
-- Or use Dashboard -> Table Editor -> messages and tick the box by hand.

-- ============================================================
-- 5. DAILY DIGEST (optional)
-- ============================================================
-- Supabase will not email you on its own. Two ways to get the digest:
--
-- Easy:  Dashboard -> Table Editor -> signatures -> subscribe to the table's
--        webhook, pointed at a Zapier or Make.com scheduled email. No code.
--
-- Proper: write a Supabase Edge Function that queries the last 24 hours and
--         sends through Resend, then schedule it with pg_cron:
--
--         select cron.schedule(
--           'hope-daily-digest', '0 13 * * *',
--           $$ select net.http_post(
--                url := 'https://YOUR_PROJECT.supabase.co/functions/v1/digest',
--                headers := '{"Authorization":"Bearer YOUR_SERVICE_KEY"}'::jsonb
--              ) $$
--         );
--
-- Until either is set up, check the dashboard. Nothing is lost either way.
