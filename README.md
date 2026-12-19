# sys-arena.co.in landing page

Next.js App Router, TypeScript, Tailwind v4 (tokens in `tailwind.config.ts`), deployed on Vercel.
The event platform lives at event.sys-arena.co.in (the "System dd" repo) and shares the same Supabase project.

```bash
pnpm install --frozen-lockfile
pnpm dev
pnpm lint && pnpm typecheck && pnpm test
pnpm build
pnpm start
```

Search for `TODO(` to find what still needs real content.

## Setup

1. **Keys:** copy `.env.example` to `.env.local` and fill in the three Supabase values
   (Supabase → Project Settings → API Keys). Add the same three in Vercel → Settings → Environment
   Variables. `SUPABASE_SERVICE_ROLE_KEY` is secret and server-only: never commit it.
2. **Database:** both sites share one Supabase project. The migrations in `supabase/migrations` are
   already applied; copy them into the platform repo (`System dd/supabase/migrations`) so its history matches.

## Content

Page text lives in the `cms_content` table (one row per section) and falls back to the built-in copy in
`src/lib/content/defaults*.ts` when a row is missing or invalid. Sections added later (such as the
FAQ and "What is SYS-Arena?") show from the built-in copy until a row is added for them; the
table's `key` check lists the allowed blocks, so a new block needs a migration that adds its key first.

## Royal Midnight theme

Colours are shared CSS variables in `src/app/globals.css`. The contrast test checks the palette's
body and accent text against page, section, and card surfaces for WCAG AA.

## Production deployment

The project is configured for Vercel. Set `NEXT_PUBLIC_SUPABASE_URL`,
`NEXT_PUBLIC_SUPABASE_ANON_KEY`, and `SUPABASE_SERVICE_ROLE_KEY` in the deployment environment.
Keep the service-role key server-only. Vercel can use the `pnpm build` script as its production
build command; run the checks above before deploying.
