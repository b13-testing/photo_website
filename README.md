# Noir & Light Photography

A static photography portfolio with Supabase-backed administration. No build step required.

## Deploy on GitHub Pages
1. Extract this ZIP. Create a GitHub repository, then upload the contents of the extracted folder (including `.github/workflows/pages.yml` if using Actions). The index.html must be at repository root.
2. In Settings > Pages choose Deploy from a branch, main, /(root). Alternatively choose GitHub Actions to use the included workflow. Do not use both approaches.
3. Visit the URL displayed in Settings > Pages. Demo mode works without a backend.

## Enable real uploads and enquiries
1. Create a project at https://supabase.com/dashboard.
2. In Authentication > Users create an administrator with a strong password and confirmed email. Disable public signups in Authentication settings.
3. Run setup.sql in the SQL Editor of the new project. Then run the final commented INSERT separately with your actual administrator email, removing the comment prefix. Verify one row is inserted.
4. In config.js set url to your project URL and anonKey to the public anon or publishable key. NEVER use a service-role or secret key. Commit and push the updated config.js.
5. In Authentication URL configuration set Site URL to your GitHub Pages URL.
6. Open your deployed site, open admin.html at the same site URL, sign in, upload JPEG/PNG/WebP images. Photos are converted to WebP, maximum 2400 pixels on the longest side. Original files are not retained; keep backups.
7. Test upload, publish, unlist, delete, logout, anonymous gallery viewing and enquiry submission. Enquiries are read in Studio; no email notifications are configured.

## Customize
Replace the brand and biography in index.html. Replace images/hero.svg and images/about.svg with your own images and change the matching URLs in style.css. Demo gallery illustrations disappear when connected to Supabase. Categories are created by entering a collection name during upload.

## Launch checklist and limitations
- This is a deployable starter, not an independently audited production system. Backend integration has not been live-tested. Test on your own project before launch.
- The storage bucket is public: unlisting removes a photo from the gallery but does not revoke its direct URL. Do not upload confidential client photos. Private galleries require a separate private bucket and authorization design.
- Public enquiry submission needs server-side CAPTCHA/rate limiting before a high-traffic launch. Add a privacy notice and retention process appropriate to your jurisdiction.
- Print purchase enquiries are supported, not checkout or payment processing.
- No domain, paid hosting, automatic backups, email notifications or analytics are provisioned. Monitor storage quotas and keep independent backups.
- External Google Fonts and pinned Supabase CDN library require internet access. Consider self-hosting dependencies and setting a restrictive CSP for production.

## Separate public and administrator pages
Visitors use index.html (or the root URL). The photographer uses admin.html. There is no admin link in public navigation. The admin URL is not a security boundary; Supabase authentication and row-level policies enforce access.
