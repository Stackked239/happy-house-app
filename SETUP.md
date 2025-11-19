# Happy House - Quick Setup Guide

Complete step-by-step guide to get your Happy House app running.

## Prerequisites

- Node.js 18+ installed ([Download here](https://nodejs.org/))
- Git (for cloning)
- A Supabase account (free tier works great)

## Step 1: Install Dependencies

```bash
npm install
```

This will install all required packages including React, Material-UI, Supabase client, RRule, and more.

## Step 2: Supabase Setup

### Create Your Project

1. Visit [https://supabase.com](https://supabase.com)
2. Click "New Project"
3. Fill in:
   - **Organization**: Create new or select existing
   - **Name**: `happy-house` (or your choice)
   - **Database Password**: Create strong password (save this!)
   - **Region**: Select closest to your location
4. Wait ~2 minutes for project creation

### Run Database Migration

1. In Supabase dashboard, go to **SQL Editor**
2. Click **New Query**
3. Copy entire contents of `supabase/migrations/20250119_initial_schema.sql`
4. Paste into editor
5. Click **Run** (or press Ctrl/Cmd + Enter)
6. Verify success: Check **Database** → **Tables** (should see 5 tables)

### Create Avatar Storage

1. In Supabase dashboard, go to **Storage**
2. Click **New Bucket**
3. Bucket name: `avatars`
4. **Public bucket**: ✅ Check this box
5. Click **Create Bucket**

**That's it!** Public buckets in Supabase automatically allow read access. For upload permissions, we'll add a simple policy:

6. Click on the `avatars` bucket
7. Go to **Policies** tab
8. Click **New Policy** → **For full customization**
9. For **INSERT** policy:
   - Policy name: `Allow public uploads`
   - Target roles: `public`
   - Policy definition: `(bucket_id = 'avatars')`
   - Click **Review** → **Save Policy**
10. For **UPDATE** policy:
   - Policy name: `Allow public updates`
   - Target roles: `public`
   - Policy definition: `(bucket_id = 'avatars')`
   - Click **Review** → **Save Policy**
11. For **DELETE** policy:
   - Policy name: `Allow public deletes`
   - Target roles: `public`
   - Policy definition: `(bucket_id = 'avatars')`
   - Click **Review** → **Save Policy**

### Get API Credentials

1. Go to **Project Settings** → **API**
2. Copy these values (you'll need them next):
   - **Project URL**: `https://xxxxx.supabase.co`
   - **anon public key**: Long string starting with `eyJhbGciOi...`

## Step 3: Environment Configuration

Create a `.env` file in the project root:

```bash
VITE_SUPABASE_URL=your-project-url-here
VITE_SUPABASE_ANON_KEY=your-anon-key-here
VITE_APP_PIN=1234
```

**Important**: Replace the placeholder values with your actual Supabase credentials from Step 2!

**Security Tip**: Change the PIN from `1234` to something more secure (4-6 digits).

## Step 4: Run Development Server

```bash
npm run dev
```

The app will start at [http://localhost:3000](http://localhost:3000)

## Step 5: First Login & Setup

1. **Enter PIN**: Default is `1234` (or what you set in `.env`)
2. **Add Family Members**:
   - You'll be redirected to Settings (no users yet)
   - Click "Add Member"
   - Fill in name, select color, choose age category
   - Optionally upload avatar photo
   - Click "Add"
   - Repeat for all family members
3. **Select Current User**: Click your avatar in top bar to switch between users

## Step 6: Create Your First Task

1. Go to **Tasks** (from navigation)
2. Click "New Task"
3. Fill in:
   - Title: "Test Task"
   - Room: Kitchen
   - Task Type: Quick Tidy
   - Assign to yourself
   - Priority: Medium
   - Duration: 15 minutes
   - **Recurrence**: Try "Daily" or "Weekly"
4. Click "Create"
5. See your task appear!

## Step 7: Explore Features

- **Dashboard**: View today's tasks and stats
- **Calendar**: See all tasks in calendar view
- **Inventory**: Add cleaning supplies
- **Archive**: View completed task history

## Deployment to Vercel

### Option 1: Using Vercel CLI

```bash
# Install Vercel CLI
npm install -g vercel

# Deploy
vercel

# Follow prompts and add environment variables when asked
```

### Option 2: Using Vercel Dashboard

1. Push code to GitHub/GitLab
2. Go to [https://vercel.com](https://vercel.com)
3. Click "Add New Project"
4. Import your repository
5. Add Environment Variables:
   - `VITE_SUPABASE_URL`
   - `VITE_SUPABASE_ANON_KEY`
   - `VITE_APP_PIN`
6. Click "Deploy"
7. Wait ~2 minutes
8. Your app is live! 🎉

## Troubleshooting

### Can't login / "Incorrect PIN"
- Check `.env` file exists and has correct `VITE_APP_PIN`
- Restart dev server after changing `.env`

### "Missing Supabase environment variables"
- Verify `.env` has `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`
- Make sure variable names are exactly as shown
- Restart dev server

### Avatar upload not working
- Verify `avatars` bucket exists in Supabase Storage
- Check bucket is **Public**
- Verify RLS policy allows public access

### No tasks showing on calendar
- Ensure tasks have start dates
- Check task recurrence rules are valid
- Try creating a simple one-time task first

### Build errors
- Run `npm install` again
- Delete `node_modules` and `package-lock.json`, then `npm install`
- Ensure Node.js version is 18+

### TypeScript errors
- Run `npm run typecheck` to see all errors
- Most common: missing imports or type mismatches
- Check all paths use `@/` prefix for imports

## Next Steps

1. **Customize Colors**: Edit `src/lib/theme.ts` to change primary color
2. **Add More Rooms**: Edit `ROOMS` constant in `src/types/index.ts`
3. **Create Recurring Tasks**: Use the advanced recurrence builder for complex schedules
4. **Track Inventory**: Add all your cleaning supplies to get low-stock alerts
5. **Build Habits**: Complete tasks daily to build streaks!

## Advanced: Custom Recurrence Examples

### Every Weekday (Mon-Fri)
- Frequency: Weekly
- Select days: Mon, Tue, Wed, Thu, Fri

### First Monday of Every Month
- Frequency: Monthly
- Pattern: On specific weekday
- Position: First
- Day: Monday

### Every 3 Days
- Frequency: Daily
- Interval: 3

### Last Friday of Every Month
- Frequency: Monthly
- Pattern: On specific weekday
- Position: Last
- Day: Friday

## Support

For questions or issues:
1. Check this guide and README.md
2. Review Supabase dashboard for data/errors
3. Check browser console for JavaScript errors
4. Verify all environment variables are set correctly

---

**You're all set!** Enjoy your organized, happy household! 🏠✨
