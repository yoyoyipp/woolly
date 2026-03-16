# Woolly — Setup Guide

Five steps from zero to live app. Takes about 15 minutes.

---

## Step 1 — Supabase: Create the database tables

1. Go to [supabase.com](https://supabase.com) and open your project
2. In the left sidebar click **SQL Editor**
3. Click **New query**
4. Open the `schema.sql` file from this folder, select all the text, and paste it in
5. Click **Run** (the green button)
6. You should see "Success. No rows returned" — that means it worked ✓

---

## Step 2 — Supabase: Copy your API keys

1. In the left sidebar click **Project Settings** (the gear icon at the bottom)
2. Click **API**
3. You'll see two values — copy both:
   - **Project URL** — looks like `https://abcdefgh.supabase.co`
   - **anon / public key** — a long string starting with `eyJ...`

---

## Step 3 — Add your keys to index.html

1. Open `index.html` in any text editor (TextEdit on Mac, Notepad on Windows)
2. Near the very bottom of the file, find these two lines:
   ```
   const SUPABASE_URL      = 'YOUR_SUPABASE_URL';
   const SUPABASE_ANON_KEY = 'YOUR_SUPABASE_ANON_KEY';
   ```
3. Replace `YOUR_SUPABASE_URL` with your Project URL (keep the quotes)
4. Replace `YOUR_SUPABASE_ANON_KEY` with your anon key (keep the quotes)
5. Save the file

---

## Step 4 — GitHub: Create a repo and upload your files

1. Go to [github.com](https://github.com) and click the **+** → **New repository**
2. Name it `woolly`, set it to **Public**, click **Create repository**
3. On the next page click **uploading an existing file**
4. Drag in `index.html`, `schema.sql`, and `SETUP.md`
5. Click **Commit changes**

---

## Step 5 — Vercel: Deploy

1. Go to [vercel.com](https://vercel.com) and click **Add New → Project**
2. Click **Import** next to your `woolly` GitHub repo
3. Leave all settings as default and click **Deploy**
4. In about 30 seconds you'll get a live URL like `woolly.vercel.app` 🎉

---

## Supabase: Turn off email confirmation (optional but recommended for now)

By default Supabase requires users to confirm their email before they can sign in. To disable this while you're testing:

1. Supabase → **Authentication** → **Email**
2. Toggle off **Enable email confirmations**
3. Save

You can turn it back on once real users start signing up.

---

## Adding a custom domain later

In Vercel → your project → **Settings** → **Domains** — you can add any domain you own.

---

## Need to make changes?

Edit `index.html` in any text editor, go back to your GitHub repo, click `index.html`, click the pencil ✏️ icon to edit, paste in your changes, and commit. Vercel will auto-redeploy within seconds.
