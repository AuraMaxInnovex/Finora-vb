# FINORA – Your Money, Your Plans

A personal money app: daily budget, balance, bills, budgets and savings goals.
With Supabase connected, people sign in with email and password, and their data syncs across all their devices.
Without it, the app still works and saves on the device only.

## 1. Set up Supabase (about 5 minutes)

1. Go to https://supabase.com, sign up, and click **New project**. Pick a name, a database password and the region closest to you.
2. When it's ready, open **SQL Editor** › **New query**. Paste everything in `supabase-setup.sql` and press **Run**. You should see "Success".
3. Open **Project Settings** › **API** (or the **Connect** button) and copy:
   - the **Project URL** (`https://xxxx.supabase.co`)
   - the **anon / publishable** key. Never use the `service_role` / secret key.
4. Open `config.js` and paste those two values between the quotes.

## 2. Put it on GitHub Pages

1. On https://github.com, click **New repository**, name it (for example `finora`), make it **Public**, and create it.
2. Click **uploading an existing file**. Drag in **everything inside this folder** (not the folder itself), so `index.html` is at the top level. Click **Commit changes**.
3. Go to **Settings** › **Pages**. Under *Build and deployment*, choose **Deploy from a branch**, branch **main**, folder **/ (root)**, then **Save**.
4. After a minute or two your site is live at `https://YOUR-USERNAME.github.io/finora/`.

## 3. Tell Supabase your site address

In Supabase › **Authentication** › **URL Configuration**:
- **Site URL**: `https://YOUR-USERNAME.github.io/finora/`
- **Redirect URLs**: add the same address.

This makes the "confirm your email" and "reset password" links open your site.

## Changing the Supabase keys later
Edit `config.js` on GitHub (pencil icon) and commit. The site updates in about a minute.
