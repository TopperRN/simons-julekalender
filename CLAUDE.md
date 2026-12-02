# Simons julekalender

A static advent calendar (Danish "julekalender") with a Supabase backend, hosted on GitHub Pages.

- `index.html` — public page for friends. No login. Shows 24 doors; a door unlocks on its date in December (Europe/Copenhagen).
- `admin.html` — Simon's dashboard. Email + password login (Simon sets his own password via "Skift adgangskode" after a first magic-link login); magic link kept as fallback (`shouldCreateUser: false`). Edit title, text, picture and link per door.
- `common.js` — Supabase client, date helpers, door dialog. `config.js` — Supabase URL + anon key.
- `style.css` — shared styles. `supabase/setup.sql` — table, RLS, storage bucket and policies.

No build step: plain HTML + ES modules, supabase-js loaded from jsDelivr.

## Security model (keep it this way)
- RLS on `public.doors`: anon can only SELECT rows where `day <= open_up_to()` (Danish date), so content is never sent early.
- Only `is_admin()` (JWT email = Simon's email) can write rows or upload/delete in the `doors` bucket.
- Pictures live in a public bucket with random UUID file names.
- The anon key in `config.js` is public by design. Never put the service_role key in any file in this repo.
- All door content is inserted with `textContent`, never `innerHTML`. Links must start with `https://`.

## Setup checklist (do these with Simon, in order)
1. Supabase project exists. Get Project URL + anon public key (Project Settings → API) and put them in `config.js`.
2. Ask Simon for his admin email. Replace `YOUR@EMAIL.COM` in `supabase/setup.sql`, then run the file
   (Supabase SQL Editor, or `supabase db query` / `psql` with the DB connection string if the CLI is set up).
3. Create Simon's auth user: Supabase → Authentication → Users → Add user → his email (or `supabase` CLI).
   Ask Simon to do this himself if it needs a password — don't type passwords for him.
   If the user was made with "Send invitation", it stays unconfirmed and the login link fails with
   "Signups not allowed" once sign-ups are off. Fix in SQL Editor:
   `update auth.users set email_confirmed_at = coalesce(email_confirmed_at, now()) where email = '<his email>';`
4. Authentication → Sign In / Providers: turn OFF "Allow new users to sign up".
5. Create a GitHub repo (e.g. `simons-julekalender`), push these files, enable Pages
   (Settings → Pages → Deploy from branch → `main` / root). Site URL: `https://<user>.github.io/simons-julekalender/`.
6. Supabase → Authentication → URL Configuration: set Site URL to the Pages URL and add
   `https://<user>.github.io/simons-julekalender/admin.html` to Redirect URLs.
7. Test: open `admin.html`, log in via the email link, fill door 1, save. Open `index.html` in a private window and open door 1.
   Check that a future door (e.g. 24) is NOT returned: `select * from doors` as anon returns only opened days.

## Local preview
`python3 -m http.server 8000` in this folder, then http://localhost:8000 (add `http://localhost:8000/admin.html` to Supabase Redirect URLs to log in locally).
