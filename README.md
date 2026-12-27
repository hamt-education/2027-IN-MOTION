# 2027: In Motion — free cloud-sync build

## What's changed
- Local browser storage remains the immediate local copy.
- Optional Supabase Auth (email/password) and private cloud backup.
- Automatic debounced sync after changes, plus a manual Sync now button.
- On a device with an existing cloud backup, first sign-in asks whether to load cloud data or upload that device's local data.
- JSON export/import remains available as an additional independent backup.

## 1. Create a free Supabase project
1. Create/sign in to a Supabase account at https://supabase.com/dashboard.
2. Create a project on the Free plan.
3. In Project Settings → API (or API Keys), copy the Project URL and the publishable key. The legacy `anon` key is also suitable for a browser client. Never use `service_role` or a secret key in this app.
4. Open SQL Editor → New query. Paste and run `supabase-setup.sql`. This creates a private table with Row Level Security policies so each authenticated user can read/write only their own row.

## 2. Publish the updated app
Replace the old `index.html` in your GitHub Pages repository with this version. Keep `manifest.webmanifest` and `sw.js` from the original app. If the app seems stuck on an old version, hard-refresh or clear the site cache once.

## 3. Connect the app
1. Open your GitHub Pages URL. Go to Settings & backup → Cloud backup & sync.
2. Enter Project URL and publishable/anon key, then Save project details.
3. Enter your email and a password (at least 8 characters) and choose Create account.
4. If Supabase email confirmation is enabled, confirm the email, return to the app and choose Sign in & sync.
5. First sync: if the cloud is empty, your existing local data is uploaded. If cloud data already exists and this device has local edits, the app asks which copy to keep.
6. On your iPhone, open the same GitHub Pages URL, enter the same project details and sign in with the same account.

## Security notes
- The browser receives only the Supabase publishable/anon key. This key is designed for public clients; Row Level Security is what protects the data.
- Never put a Supabase service-role key or secret key in `index.html`, GitHub Pages, or a public repository.
- The SQL script enables RLS and defines per-user policies. Do not remove them.
- The app stores the Supabase project URL/key and login session in browser storage; use a personal device and keep its screen lock enabled.

## Free-plan limitations
Supabase currently lists 500 MB database size, 50,000 monthly active users and 5 GB egress on its Free plan. Free projects can pause after a week of inactivity. The Free plan does not provide automatic daily database backups. Cloud sync is therefore not a substitute for periodically exporting the app's JSON backup. See https://supabase.com/pricing and https://supabase.com/docs/guides/platform/backup-restore.

## Conflict behaviour
This simple first version uses a single backup row per account. Changes are synced after a short delay and the latest save wins. Avoid editing the same day simultaneously on two devices. Sign in on the second device after the first has synced, then use Sync now if needed.
