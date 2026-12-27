# Photography — GitHub edition 8
Target: b13-testing/photo_website, main branch.

BACK UP your existing repository first. This edition replaces the sample portfolio with 17 supplied photographs. Upload all files, including gallery.json and images/. If your live gallery has a contact email or other photos you want to retain, merge those settings or entries before replacing gallery.json. Old demo SVG files can be removed. Enable Settings > Pages > Deploy from a branch > main > /(root).

Open https://b13-testing.github.io/photo_website/admin.html. Create a fine-grained personal access token at https://github.com/settings/personal-access-tokens/new restricted to photo_website with Contents read/write and Metadata read. Enter it in the admin login. No demo login exists. Token is held in memory until logout/reload; never commit it. Repository write access is required; token permissions are enforced by GitHub on each write.

Select JPEG/PNG/WebP images under 20 MB, enter collection and optional title, keep Publish immediately checked and upload. Images and gallery metadata are committed to main. Check https://github.com/b13-testing/photo_website/actions for deployment completion, then refresh the public gallery. If an earlier upload left images without gallery entries, use Find unregistered images and confirm publication. This only scans the top-level images folder and registers JPEG/PNG/WebP files. Do not use it for private images.

Public site: https://b13-testing.github.io/photo_website/ . Contact uses email. All repository images and history are public, including unlisted/deleted images. No confidential galleries or payment processing. GitHub Pages is static; no independent username/password account is possible without a backend. Live API and deployment must be tested with your own token. The duplicate moon upload is included only once.

Version 8: public gallery uses page-relative URLs and embedded backup copies of the original 17 images if image requests fail. New admin uploads still require deployed image files. Gallery metadata is fetched normally, with an offline initial-gallery fallback. Upload the contents of this ZIP to the repository root, not the ZIP itself.
