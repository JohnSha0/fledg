# Fledg

Hyper-local marketplace for quick gigs in your town (tutoring, design, photography, events, errands), built with **TanStack Start, React 19, Tailwind CSS, and Supabase**.

## Database & Email OTP (Supabase)
1. Create a Supabase project and run the SQL migrations in `supabase/migrations/`.
2. Copy `.env.example` to `.env` and fill in `VITE_SUPABASE_URL` and `VITE_SUPABASE_PUBLISHABLE_KEY`.
3. Add your deployed URL under **Supabase → Authentication → URL Configuration → Redirect URLs**.
4. *(Recommended for Email OTP)* Under **Supabase → Auth → SMTP Settings**, connect a free SMTP provider such as **Brevo** (300 emails/day) or **Resend** (100 emails/day) so login OTP emails aren't capped by Supabase's built-in ~2–4 emails/hour limit.

## Deployment Options

### Option A: Your Own Server (Linux / Node)
1. Install dependencies: `npm install`
2. In `vite.config.ts`, replace the Cloudflare-bundled config with standard TanStack Start + Nitro (`node-server`) plugins if not deploying to Cloudflare.
3. Build and run behind Nginx/Caddy: `npm run build` and start the generated server output with `VITE_SITE_URL` set to your domain.

### Option B: Cloudflare Workers (Free Tier)
1. In **Cloudflare Dashboard → Workers & Pages → Create → Import a Git repository**, select this repository.
2. Build command: `npm run build`
3. Deploy command: `npx wrangler deploy`
4. Add environment variables: `VITE_SUPABASE_URL`, `VITE_SUPABASE_PUBLISHABLE_KEY`, and `VITE_SITE_URL` (`https://<your-worker>.workers.dev`).
