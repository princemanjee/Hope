# Bring Hope Home

Public appeal site. Live at https://princemanjee.github.io/Hope/

## Publishing
1. Copy the contents of this folder into the root of the `Hope` repo (index.html, support.js, .nojekyll, photos/).
2. Repo Settings -> Pages -> Source: "Deploy from a branch", branch `main`, folder `/ (root)`.
3. Wait ~1 minute. The site appears at https://princemanjee.github.io/Hope/

`.nojekyll` is required — it tells GitHub Pages to serve the files as-is instead of running Jekyll.

## Supabase setup (required before launch)

Petition signatures and guestbook messages go to Supabase — a free Postgres
database. No monthly submission cap.

1. Create a free project at https://supabase.com
2. Dashboard -> SQL Editor -> New query. Paste in all of `supabase-setup.sql`
   from this folder and run it. That creates the tables, the public views, and
   the security rules.
3. Dashboard -> Project Settings -> API. Copy two values:
   - **Project URL** (https://xxxx.supabase.co)
   - **anon public** key
4. Open `index.html`, find the `data-props` line near the bottom, and paste
   them in as the defaults for `supabaseUrl` and `supabaseAnonKey`.

The anon key is safe to publish — the row-level security policies in the SQL
file are what protect the data. Never paste the *service_role* key anywhere
near this file.

## How the two forms behave

**Signatures** save immediately and the counter updates for everyone. Emails are
never readable through the public API. A signer's name appears on the page only
if they ticked the box, and then only as first name, last initial, and city.

**Messages** arrive hidden. Nothing shows on the site until you approve it:

    update messages set approved = true where id = 12;

Or tick the `approved` box in Dashboard -> Table Editor -> messages. The
bottom of `supabase-setup.sql` has the queries for reviewing what is waiting.

## Daily digest

Supabase does not email on its own. Section 5 of `supabase-setup.sql` covers
two ways to set one up. Until then, check the dashboard — nothing is lost.
