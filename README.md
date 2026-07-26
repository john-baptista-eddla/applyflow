# ApplyFlow — Job Application Tracker

A professional full-stack job application tracker built with **Next.js, TypeScript, Supabase Auth, PostgreSQL, and Row Level Security**. It helps job seekers track roles, manage their pipeline, schedule follow-ups, and understand search performance.

![License](https://img.shields.io/badge/license-MIT-56e5bd) ![Next.js](https://img.shields.io/badge/Next.js-15-black) ![Supabase](https://img.shields.io/badge/Supabase-PostgreSQL-3ECF8E)

## Features

- Email/password authentication with confirmation flow
- Private, row-level-secured application data
- Create, edit, and delete job applications
- Pipeline statuses: Saved, Applied, Interview, Offer, Rejected
- Store role, company, location, job URL, dates, salary range, and notes
- Dashboard KPIs and pipeline analytics
- Responsive, accessible dark interface
- Middleware-protected dashboard routes

## Tech stack

| Area | Technology |
| --- | --- |
| Framework | Next.js 15, React 19, TypeScript |
| Authentication & database | Supabase Auth + PostgreSQL |
| Security | Supabase Row Level Security (RLS) |
| UI | CSS, Lucide icons |
| Deployment | Vercel |

## Local setup

### 1. Clone and install

```bash
git clone https://github.com/john-baptista-eddla/applyflow.git
cd applyflow
npm install
```

### 2. Create a Supabase project

1. Create a project at [supabase.com](https://supabase.com).
2. Open **SQL Editor**, paste the content of [`supabase/schema.sql`](./supabase/schema.sql), and run it.
3. In **Authentication → URL Configuration**, add `http://localhost:3000/auth/callback` as a redirect URL.
4. Copy the project URL and anon key from **Project Settings → API**.

### 3. Configure environment variables

```bash
cp .env.example .env.local
```

Fill in the values in `.env.local`. Never commit this file.

### 4. Start the app

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000).

## Deploy to Vercel

1. Push the repository to GitHub.
2. Import it into Vercel.
3. Add `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY` under Vercel **Environment Variables**.
4. Add `https://YOUR-DOMAIN.vercel.app/auth/callback` to Supabase Auth redirect URLs.
5. Deploy.

## Suggested enhancements

- Email follow-up reminders using Vercel Cron and Resend
- CSV export/import
- Kanban pipeline view
- Resume attachment per application
- Company and role analytics
- OAuth login
- Automated tests with Playwright

## Security note

The app uses an anonymous Supabase key in the browser, which is intended for public clients. Data protection comes from the SQL Row Level Security policy in `supabase/schema.sql`. Do **not** expose a Supabase service-role key in the frontend.

## License

MIT — use and adapt this project with attribution where appropriate.
