# Moving to hope.princerehman.com

The `CNAME` file in this folder holds the subdomain. Commit it to the repo root
and add one DNS record. That is the whole job.

## The DNS record

At whatever DNS host runs princerehman.com:

| Type  | Name | Value                   | TTL     |
| ----- | ---- | ----------------------- | ------- |
| CNAME | hope | princemanjee.github.io. | default |

Name is just `hope`, not the full `hope.princerehman.com` — most hosts append the
domain for you. If yours wants the full name, use the full name.

The trailing dot on the value is required by Cloudflare and Route 53, ignored by
most others, and rejected by a few. Drop it if your host complains.

**Cloudflare users:** set the record to **DNS only** (grey cloud). Leave it grey
until GitHub has issued the certificate, then you may switch it to orange.

## Then in GitHub

1. Settings -> Pages. The Custom domain field should already read
   `hope.princerehman.com`, picked up from the CNAME file.
2. Wait for the green check. Ten minutes is typical, a few hours is possible.
3. Tick **Enforce HTTPS**. Free, automatic, and not optional — without it
   browsers will warn visitors before they read a word.

## What this changes and what it does not

`princemanjee.github.io/Hope/` keeps working and redirects here, so links you
already shared stay good.

Supabase needs no changes. The anon API accepts requests from any origin, so the
petition and guestbook keep working the moment the domain resolves.

All asset paths in `index.html` are relative, so the photos load the same at a
domain root as they did in a subfolder.

## If you later want princerehman.com/Hope instead

Delete the `CNAME` file. A project repo with no CNAME inherits the domain from
your `princemanjee.github.io` user site and publishes as a path underneath it.
Keeping the CNAME and expecting the path to work is the one combination that
does not.
