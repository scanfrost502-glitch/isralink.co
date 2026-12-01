# ISRALINK — Smart Home & Electrical Engineering Website

A responsive Next.js 14 starter website for ISRALINK, styled from the supplied BetterForm logo reference. The custom ISRALINK mark uses a linked-chain symbol, with the reference's bold wordmark treatment and charcoal / white / lime palette.

## Included

- Responsive homepage and navigation
- About, services, projects, engineering insights, contact and quotation pages
- WhatsApp quotation handoff to **07018671363**
- Customer portal and admin dashboard interface previews
- Supabase starter database schema with profiles, quote requests, projects, updates, blog and gallery tables
- Vercel-ready Next.js project structure

## Deploy to Vercel

1. Extract `isralink-vercel.zip` on your computer.
2. Create a GitHub repository and upload the contents of the extracted folder (the `package.json` must be at the repository root).
3. In Vercel, choose **Add New → Project**, import the repository, and keep the detected framework as **Next.js**.
4. Deploy. No environment variables are required for the public marketing pages and WhatsApp quote handoff.
5. To use your own domain, open the Vercel project **Settings → Domains** and add it there.

You can also deploy with the Vercel CLI from the project folder:

```bash
npm install
npm run build
npx vercel
```

## Supabase setup for live customer accounts and admin data

The included customer portal and admin pages are currently interface previews. They do not yet authenticate users or read/write project records. The quotation form currently opens WhatsApp with the customer's submitted details; it does not save the request to a database.

To activate the backend:

1. Create a Supabase project.
2. Open **SQL Editor** and run `supabase/schema.sql`.
3. In Supabase **Project Settings → API**, copy the Project URL and anon/public key.
4. Copy `.env.example` to `.env.local` and set:

```env
NEXT_PUBLIC_SUPABASE_URL=https://YOUR_PROJECT.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=YOUR_SUPABASE_ANON_KEY
NEXT_PUBLIC_WHATSAPP_NUMBER=07018671363
NEXT_PUBLIC_HELPDESK_NUMBER=07038815667
NEXT_PUBLIC_COMPANY_EMAIL=isralinkinc@gmail.com
```

5. Add the same environment variables in Vercel under **Project → Settings → Environment Variables**, then redeploy.
6. Create the first account through Supabase Auth. Find its UUID in Authentication → Users, then promote it to admin using the SQL statement at the bottom of `supabase/schema.sql`.
7. Before using real customer records, implement Supabase Auth sign-in, server-side session verification and admin-role route protection. The current `/admin` route is explicitly a preview and is **not protected**. Do not expose it as an operational admin system until this is implemented and tested.

The SQL enables row-level security and establishes starter policies. Review and test all policies with a qualified developer before production, especially quote intake, customer ownership and admin privileges.

## Brand and content notes

- Main WhatsApp: 07018671363
- Help desk: 07038815667
- Email: isralinkinc@gmail.com
- Location: Lagos, Nigeria
- Tagline: Engineering Power. Designing Comfort.
- Palette: charcoal `#253238`, dark `#172329`, lime `#b8f20b`, white.

Project photos currently use illustrative stock photography. Replace them with genuine ISRALINK installation photographs before describing them as completed company projects. Confirm company history, certifications, office address, service coverage and testimonials before publishing those claims.

## Useful commands

```bash
npm install       # install dependencies
npm run dev       # local development at http://localhost:3000
npm run build     # production build check
npm start         # run production build locally
```
