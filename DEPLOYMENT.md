# RX3 Enterprise - Production Configuration & Deployment Guide

## 1. Required Environment Variables (Production)
These variables must be set in your CI/CD provider (Vercel, Railway, etc.) or your production `.env` file.

| Variable | Description | Source |
| :--- | :--- | :--- |
| `NEXT_PUBLIC_SUPABASE_URL` | Your production Supabase URL | Supabase Dashboard |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Your production Anon Key | Supabase Dashboard |
| `SUPABASE_SERVICE_ROLE_KEY` | **SECRET:** Required for AI and API routes | Supabase Dashboard |
| `POS_API_SECRET` | **SECRET:** For third-party POS integrations | Generate a strong UUID |
| `NODE_ENV` | Must be `production` | Environment |

---

## 2. Supabase Production Checklist
- [ ] **RLS Policies**: Ensure all policies from `schema.sql` are applied.
- [ ] **Auth**: Configure production Redirect URLs in Supabase Authentication > Settings.
- [ ] **DB Backups**: Enable PITR (Point In Time Recovery) for Enterprise data safety.

---

## 3. dbt Cloud / Production Setup
To run your analytics in production:
1. Link your GitHub repo to dbt Cloud.
2. Configuration:
   - **Type**: postgres
   - **Host**: `db.<your-id>.supabase.co`
   - **User**: `postgres`
   - **Threads**: 8 (recommended for performance)
3. Schedule `dbt run` every 4 hours or after large transaction batches.

---

## 4. Deployment Pipeline (GitHub Actions / Vercel)
The project is optimized for Vercel. 
- Deployment command: `npm run build`
- Output directory: `.next`
- Pre-deployment check: `npm run lint`
