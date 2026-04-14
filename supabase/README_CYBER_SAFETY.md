# Setup Supabase for Cyber Safety Training Game

## 1) Create a Supabase project
1. Go to [Supabase Dashboard](https://supabase.com)
2. Create a new project
3. Copy:
   - `Project URL`
   - `anon public key`

## 2) Run SQL migrations (in SQL Editor)
Run these files in order:
1. `supabase/cyber_safety_schema.sql`
2. `supabase/seed_cyber_safety_data.sql` (recommended to have demo content)

Notes:
- The schema enables RLS on all game tables.
- `profiles` uses a trigger to auto-create a row on sign-up (username is derived from metadata or email).

## 3) Configure environment variables for the Expo app
Create/edit `.env` at the repo root with:
```env
EXPO_PUBLIC_SUPABASE_URL=your-project-url
EXPO_PUBLIC_SUPABASE_ANON_KEY=your-anon-key
```

## 4) Generate TypeScript types (recommended)
If you use Supabase CLI:
```bash
npx supabase login
supabase link --project-ref <YOUR_PROJECT_REF>
supabase gen types typescript --local > src/types/database.types.ts
```

If you don’t regenerate types, keep the app’s existing `src/types/database.types.ts` in sync with your DB schema.

## 5) Verify end-to-end
1. Sign up with email/password
2. Choose username + avatar in the onboarding screen
3. Go to a lesson and finish a quiz
4. Open `Bảng xếp hạng` and confirm points appear

