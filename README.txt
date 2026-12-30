MHA ORDER FORM — TWO SEPARATE PAGES

FILES
1) index.html — CUSTOMER ORDER FORM
2) admin.html — OWNER ADMIN PANEL
3) manifest.json — installable app information
4) service-worker.js — basic app-shell cache

OWNER LOGIN (email is already filled in on admin.html)
Owner email: mehmathassan4@gmail.com
Password: create/set your own password for this email in the matching Supabase project's Authentication > Users. Do not share your password and do not put it in a public file.

The Admin page does not create the Supabase Auth owner account. The owner email must first exist in this Supabase project. Then open the Admin link, enter the password you set, and press Login.

SUPABASE PROJECT USED BY THESE FILES
Project URL: https://nzfwrvxvdaguocgwrmro.supabase.co
The files use the project's publishable key. Never replace it with a secret/service-role key. The matching SQL setup must be run in this same project.

UPLOAD
Upload all four files to the ROOT of the GitHub repository MHA-ORDER-FORM- on branch main. Do not put them inside another folder. Keep their exact filenames.

LINKS AFTER GITHUB PAGES PUBLISHES
Customer: https://mehmathassan4-droid.github.io/MHA-ORDER-FORM-/
Admin: https://mehmathassan4-droid.github.io/MHA-ORDER-FORM-/admin.html

HOW IT WORKS
- You open the Admin link, enter the prefilled owner email and your password, then add categories and products.
- Add product name, formula/composition, company, MRP, optional photo, and one or more categories.
- Customers do not log in. Send them only the Customer link.
- Customer enters Store Name, selects a category, chooses products and quantities, then presses Send Order.
- WhatsApp opens to 923003217332 with the date first, then store name, then product details and quantities, and the order total. Customer must press Send inside WhatsApp.

WHY YOUR CATALOGUE MAY STILL LOOK EMPTY
Running SQL creates database tables and permissions; it does not automatically add products or publish these website files. Upload the files to GitHub Pages, then sign in to the Admin page and add categories/products.

The service worker caches only the app shell. Live catalogue loading and opening WhatsApp require internet access.


OWNER LOGIN HELP (UPDATED)
- The password field now has a Show/Hide button.
- If Login says Invalid login credentials and this Owner account has never been created in this Supabase project, enter a password you choose and press Create Owner Account. Confirm the email if Supabase asks you to.
- If the Owner account already exists but the password is not accepted, press Forgot Password? and follow the email link.
- Never share your password with anyone.
