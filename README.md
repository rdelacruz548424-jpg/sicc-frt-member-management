# SICC — First Response Team Website

A modern public-facing website for the Samal Island City College — First Response Team (SICC-FRT), with a private administrator dashboard powered by Supabase.

## Website sections
- Member Portal with automatic member registration, sign-in/out, personal reports, and payment submissions
- Administrator report review and treasurer finance dashboard (after running the portal migration)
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

## 6. Enable the Member Portal (required)
1. Open `member-portal-schema.sql` in this repository.
2. In Supabase **SQL Editor**, run the complete file AFTER the original `schema.sql`.
3. This adds the member account link, automatic profile-creation trigger, member reports, payment submissions, finance ledger, and treasurer role.
4. Open the deployed website and select **Member Portal** in the navigation.
5. Members can create an account using their name, student ID, course/year level, email, and password. A member profile is created automatically. If Supabase email confirmation is enabled, they must confirm their email before signing in.
6. Members can submit reports and payment claims and view only their own reports and payment information.

### Treasurer access
An existing administrator can assign the treasurer role by running this SQL with the treasurer's Supabase Authentication User UID:
```sql
insert into public.treasurers (user_id)
values ('PASTE-TREASURER-USER-UUID-HERE');
```
Treasurers can review payment claims and record income and expenses in the Member Portal finance section. Administrators can review all member reports. Administrators are also authorized treasurers.

### Financial records and controls
- Member payment submissions begin as **Pending** and are not treated as verified income until reviewed.
- Verified payment submissions are added to the finance ledger as income.
- Treasurers can record other income and expenses.
- Members can view only their own payment submissions and ledger entries associated with their account.
- Do not enter bank passwords, card numbers, or other payment credentials. This portal records and tracks payments; it does not process transfers.
- Keep receipts and supporting documents according to SICC-FRT financial procedures. The optional proof field accepts a URL; it is not a file upload feature.

### Registration and privacy
Registration is automatic; there is no manual approval queue in this version. Use Supabase Auth email confirmation if you want to require email verification. New accounts create active member profiles automatically, so review your public member directory and obtain consent for public display of identifiable member information.
