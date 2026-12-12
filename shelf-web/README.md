# Shelf (standalone)

An EPUB reader that syncs your books and reading position across devices. Static files, with Supabase as the backend.

## 1. Create the backend (about 5 minutes, free tier is enough)
1. Create a project at supabase.com.
2. SQL Editor -> New query -> paste `schema.sql` -> Run. This creates the library table, a private `books` storage bucket, and rules so each user only sees their own data.
3. Project Settings -> API: copy the **Project URL** and **anon public key** into `config.js`.
4. Authentication -> Providers -> Email: keep it enabled. For quick testing, turn off "Confirm email" so new accounts can sign in immediately.
5. Authentication -> URL Configuration: set Site URL to the address where you host the app.

## 2. Host the folder
Upload this folder to any static host: Netlify (drag and drop the folder), Cloudflare Pages, GitHub Pages or Vercel. It must be served over HTTPS.
To test locally: `python3 -m http.server 8000` in this folder, then open http://localhost:8000.

## 3. Install on your phone
Open the hosted URL, sign in, then Share -> Add to Home Screen (iOS) or Install app (Android/Chrome).

## Notes
- Books you've opened are cached on the device and open offline. Progress saves resume when you're back online only if you reopen the book then.
- The free tier limits uploads to 50 MB per file; the bucket is set to that limit in `schema.sql`.
