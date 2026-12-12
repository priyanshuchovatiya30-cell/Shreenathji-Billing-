SHREENATHJI DREDGING & TUBEWELL — SIMPLE CLOUD BILLING

FILES
- index.html: the billing application
- setup.sql: creates the cloud database tables and access rules

WHAT IT DOES
- Customer list
- Dredging / tubewell / borewell bills
- Tax amount entry
- Payment register and pending balances
- Expense register
- Dashboard totals
- Printable invoices
- Cloud records shared between devices after login

SETUP (one time)
1. Open your Supabase project.
2. Open SQL Editor, choose New query.
3. Open setup.sql, copy all its contents into the SQL Editor and click Run.
4. In Supabase Project Settings > API, copy the Project URL and anon/public key.
   Do NOT use or share the service_role / secret key.
5. Open index.html in a browser. Enter the Project URL and anon/public key.
6. Create the first account with an email and password, then sign in.
7. On another device, open the same deployed website, enter the same URL/key,
   and sign in using the same account.

ONLINE WEBSITE HOSTING
This ZIP is the application source, not a deployed website. To make it available
through a public website address, upload index.html to a static host such as
GitHub Pages or Netlify. The database remains in Supabase.

SECURITY NOTE
This simple starter setup lets every authenticated account in this Supabase
project access the same business records. Only create accounts for trusted staff.
Never put a Supabase service_role/secret key in this app. For real commercial use,
add role-based permissions, backups, invoice numbering controls, GST validation,
and review the tax/accounting rules with an accountant.

DATA
Bills and records are stored in Supabase cloud, not just in the browser.
The Project URL and public key are saved in the browser's local storage.
