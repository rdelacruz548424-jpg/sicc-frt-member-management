# SICC — First Response Team Website

A modern public-facing website for the Samal Island City College — First Response Team (SICC-FRT), with a private administrator dashboard powered by Supabase.

## Website sections
- Home and organizational overview
- Public member directory with approved portraits and positions
- Activities and event listings
- Event photo gallery
- Public announcements
- Administrator dashboard for managing members, activities, photographs, and announcements

## Privacy and access
- The website is public.
- Only active member names, positions, and approved portrait URLs appear in the public directory.
- Member IDs, phone numbers, email addresses, and internal notes remain in the administrator-only members table.
- Only users registered in `public.admins` can sign in and manage content.
- Public visitors can see only published activities and announcements.
- Photos are stored in the public `sicc-frt-media` bucket. Upload, update, and delete permissions are restricted to authorized administrators.
- Obtain member consent and organizational approval before publishing identifiable portraits or event photographs.

## 1. Update the Supabase database
1. Open your Supabase project.
2. Go to **SQL Editor**.
3. Open `schema.sql` from this repository, copy the complete contents, and run it. It extends the existing member-management database and creates the public-content tables, safe public member view, media bucket, and security policies.
4. If the SQL editor reports an error, stop and resolve it before publishing the site.

## 2. Create an administrator
1. In Supabase, open **Authentication → Users**.
2. Choose **Add user** and create an administrator account using an email and a strong password.
3. Copy the user's UUID.
4. In **SQL Editor**, run this statement with the actual UUID:
   ```sql
   insert into public.admins (user_id)
   values ('PASTE-USER-UUID-HERE');
   ```
5. Keep the administrator credentials private. Only trusted officers should be assigned administrator access.

## 3. Connect the website to Supabase
1. Open `index.html` in this repository.
2. Near the bottom, locate:
   ```js
   const SUPABASE_URL = 'YOUR_SUPABASE_PROJECT_URL';
   const SUPABASE_ANON_KEY = 'YOUR_SUPABASE_ANON_KEY';
   ```
3. Replace the first value with your Supabase **Project URL**.
4. Replace the second value with your Supabase **publishable key** (or legacy anon key) from **Project Settings → API / API Keys**.
5. Save and commit the change.

**Never put the Supabase `service_role` key in website code or GitHub.** The publishable/anon key is designed for browser use; Row Level Security (RLS) policies protect the database.

## 4. Publish through GitHub Pages
1. Open this repository's **Settings → Pages**.
2. Under **Build and deployment**, set the source to **GitHub Actions**.
3. Open the **Actions** tab and wait for the deployment workflow to finish successfully.
4. The website URL is:
   https://rdelacruz548424-jpg.github.io/sicc-frt-member-management/

Every commit to the `main` branch triggers a new deployment.

## 5. Use the administrator dashboard
1. Open the public website.
2. Scroll to the footer and select **Administrator**.
3. Sign in using the Supabase administrator account.
4. Use the dashboard tabs to add or edit member profiles, create activities, upload cover and gallery photographs, and publish announcements.
5. Leave the **Publish** option unchecked when you want to save a draft without displaying it publicly.

Images must be JPG, PNG, or WEBP and no larger than 10 MB each.

## Important notes
- The public member directory displays active members. Deactivate a member to hide their public profile.
- The website includes a generic visual identity until official SICC-FRT logos, member portraits, and event photos are uploaded.
- Replace the generic Facebook link in the Contact section with the official SICC-FRT page URL when available.
- Review the public website after publishing to ensure all information and photographs have approval.
