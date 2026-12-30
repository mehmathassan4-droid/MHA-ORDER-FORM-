# MHA Order Form — GitHub Pages files

## Files
- `index.html` — customer order form (no customer login).
- `admin.html` — owner-only catalogue management.
- `manifest.json` and `service-worker.js` — basic install/offline shell support.

## Upload to GitHub
Upload all four files to the **root** of the repository `MHA-ORDER-FORM-` on the `main` branch. Keep the names exactly as shown. GitHub Pages should publish from the root of `main`.

Customer link:
`https://mehmathassan4-droid.github.io/MHA-ORDER-FORM-/`

Admin link:
`https://mehmathassan4-droid.github.io/MHA-ORDER-FORM-/admin.html`

## Owner login
In Supabase Dashboard → Authentication → Users, create/invite the owner user with:
`mehmathassan4@gmail.com`
Set a password for this user. Then use that email and password at the Admin link. Do not put the password in these files.

## Important
The SQL setup must already have been run in the matching Supabase project. The browser files use the project's publishable key; do not replace it with a secret/service-role key.

Customers do not need Supabase accounts. They open the customer link, enter Store Name, select a category, add products, and press Send Order. WhatsApp opens with a prefilled order; the customer must tap Send inside WhatsApp.

The service worker caches the app shell only. Live catalogue data and WhatsApp sending require an internet connection.
