# Publishing to princerehman.com/Hope

**Do not put a CNAME file in this repo.** That is the whole trick.

GitHub Pages already does what you want. If `princerehman.com` is served by your
user site — the repo named `princemanjee.github.io`, with the custom domain set
**there** — then every other repo of yours publishes automatically as a path
under it:

    princemanjee.github.io/Hope/   ->   princerehman.com/Hope/

A project repo inherits the custom domain from the user site. Adding a CNAME
file here would override that and pull the repo out onto its own domain, which
is the opposite of what you want.

## What to do

1. Copy this folder's contents into the root of the `Hope` repo.
2. Repo Settings -> Pages -> Source: **Deploy from a branch**, branch `main`,
   folder `/ (root)`.
3. Leave **Custom domain** blank.
4. Wait a minute, then load https://princerehman.com/Hope/

No DNS changes. Your existing site is untouched.

## If princerehman.com is not a GitHub Pages user site

If the domain is hosted elsewhere (Netlify, Vercel, a VPS, Squarespace), then
GitHub cannot serve a path under it — paths belong to whoever hosts the domain.
In that case either:

- upload this folder to your existing host as a `/Hope` directory, or
- put the site on a subdomain instead (`hope.princerehman.com`, one CNAME record).

Tell me which host runs princerehman.com and I will give you the exact steps.

## Note on paths

Everything in `index.html` uses relative paths, so it works at the repo root, in
a subfolder, or at a domain root without changes.
