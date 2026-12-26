# Noir & Light — GitHub-only photography website

No Supabase, server, database or external dependencies. GitHub Pages serves the public site; the private studio interface uses the GitHub Contents API with a repository-scoped token. All files in a public repository, including unlisted images and history, are public. Never upload confidential photos.

## Setup
1. Create a public GitHub repository, e.g. photography-website. Upload the contents of this ZIP to its root (including images). Commit to main.
2. Settings > Pages > Deploy from a branch > main > / (root) > Save. Wait for deployment.
3. Visit https://YOUR-USERNAME.github.io/photography-website/ and append admin.html for the studio.
4. In GitHub account Settings > Developer settings > Personal access tokens > Fine-grained tokens > Generate new token. Select the repository owner, only the photography repository, and repository permissions Contents: Read and write (Metadata read is automatic). Set an expiry. Organization approval may be required. Never use a broad token or commit a token.
5. Open admin.html, enter owner, repository name, main, and token. Connect. Upload photos, set collections, edit, publish or delete. Changes are committed directly to GitHub and become visible after Pages rebuilds. Disconnect when finished. Token is not stored across reloads. Branch rules must allow the token owner to commit.
6. Set your public email in the dashboard. Contact uses the visitor's email application; no server-side form or checkout. Replace branding and biography in index.html and admin.html; demo illustrations can be removed through the dashboard. Hero uses first published photo.

## Limitations and verification
GitHub Pages is static: the admin HTML is public, but repository writes require GitHub authorization. Unlisted photos are not private. Deleted files may remain in Git history and caches. GitHub Pages usage limits and terms apply; this is a portfolio, not an e-commerce service. Uploads are resized to 2400px and converted to JPEG; keep originals elsewhere. Upload one administrator at a time; concurrent edits can cause conflicts. A failed metadata commit may leave an orphan image in the repository; remove it manually. GitHub may throttle large batches. Live deployment and token permissions must be tested on your repository. For local preview use python -m http.server 8000 and open localhost:8000 (not file://).

## Demo account
Open admin.html and sign in with username admin and password StudioDemo2026! . This is a public demonstration credential, not security. Demo uploads, edits and deletes are temporary and disappear on logout or reload. To publish, disconnect and use Live publishing with your own repository-scoped GitHub token.
