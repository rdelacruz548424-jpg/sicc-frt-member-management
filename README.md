# SICC-FRT Member Management System

A responsive web application for authorized SICC—First Response Team administrators to manage member records.

## Features
- Administrator sign-in through Supabase Auth
- Member directory with search
- Add, edit, and delete member records
- Active/inactive membership status and dashboard counts
- Database access protected by Supabase Row Level Security (RLS)

## 1. Create and configure Supabase
1. Create a Supabase project at https://supabase.com/dashboard.
2. Open **SQL Editor** and run the complete contents of `schema.sql`.
3. Open **Authentication → Users** and create the first administrator user with an email and password.
4. Copy the user's UUID from the Users page.
5. In SQL Editor, run this statement, replacing the placeholder with that UUID:
   `insert into public.admins (user_id) values ('PASTE-USER-UUID-HERE');`
6. Open **Project Settings → API** (or API Keys) and copy the Project URL and the anon/public key. The anon/public key is intended for browser use; never use the service_role key.

## 2. Connect this website to Supabase
1. Open `index.html` in this repository.
2. Find `SUPABASE_URL` and `SUPABASE_ANON_KEY` near the bottom of the file.
3. Replace the two placeholder values with your Project URL and anon/public key.
4. Commit the change.

## 3. Publish with GitHub Pages
1. In GitHub, open this repository's **Settings → Pages**.
2. Under **Build and deployment**, choose **GitHub Actions** as the source.
3. The included workflow deploys the website automatically after commits to `main`.
4. Wait for the workflow to finish. Your website address will be:
   `https://rdelacruz548424-jpg.github.io/sicc-frt-member-management/`

## Security notes
- Only user UUIDs entered in the private `public.admins` table can view or manage member records.
- Do not place the Supabase service_role key in website code or commit it to GitHub.
- Use this system only for necessary organizational contact and membership details. Avoid storing medical records, passwords, government ID numbers, or other highly sensitive personal information.
- Restrict access to the GitHub repository to trusted maintainers if you do not want the website source and public configuration visible.
