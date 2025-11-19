# 🏠 Happy House - Family Cleaning Task Scheduler

A modern, mobile-first web application for managing and tracking household cleaning tasks with gamification elements. Built for single-family household use without authentication complexity.

## 🎯 Features

### Core Functionality
- ✅ **PIN Authentication** - Simple PIN-based access control
- 👨‍👩‍👧‍👦 **Family Member Management** - Add, edit, and switch between family members
- 📋 **Task Management** - Create, edit, delete, and complete cleaning tasks
- 🔄 **Robust Recurring Tasks** - Advanced scheduling with RRule (RFC 5545 standard)
- 📅 **Calendar View** - Visualize all scheduled tasks
- 📦 **Inventory Management** - Track cleaning supplies and low inventory alerts
- 📊 **Archive System** - View completed task history with export functionality
- 🎮 **Gamification** - Points, streaks, and leaderboards (Phase 2)
- 📱 **PWA Support** - Offline functionality and home screen installation (Phase 2)

### Tech Stack
- **Frontend**: React 18 + TypeScript + Vite
- **UI Library**: Material-UI (MUI) with custom theming
- **State Management**: Zustand for lightweight, performant state
- **Backend**: Supabase (PostgreSQL + Storage + Real-time)
- **Recurring Logic**: rrule library (RFC 5545 standard)
- **Calendar**: React Big Calendar
- **Routing**: React Router v6
- **Deployment**: Vercel (frontend) + Supabase (backend)

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ and npm
- Supabase account (free tier works perfectly)
- Vercel account (optional, for deployment)

### 1. Clone and Install

```bash
git clone <your-repo-url>
cd happy-house-app
npm install
```

### 2. Supabase Setup

#### Create a Supabase Project
1. Go to [https://supabase.com](https://supabase.com)
2. Click "New Project"
3. Fill in project details:
   - **Name**: happy-house
   - **Database Password**: (save this securely)
   - **Region**: Choose closest to you
4. Wait for project initialization (~2 minutes)

#### Run Database Migration
1. In your Supabase project dashboard, go to **SQL Editor**
2. Click "New Query"
3. Copy the contents of `supabase/migrations/20250119_initial_schema.sql`
4. Paste into the SQL editor and click "Run"
5. Verify tables were created in **Database** → **Tables**

#### Create Storage Bucket for Avatars
1. Go to **Storage** in Supabase dashboard
2. Click "New Bucket"
3. Name: `avatars`
4. Make it **Public**
5. Click "Create Bucket"

#### Get API Credentials
1. Go to **Project Settings** → **API**
2. Copy the following:
   - **Project URL** (e.g., `https://xxxxx.supabase.co`)
   - **anon public** key (starts with `eyJhbGciOi...`)

### 3. Environment Configuration

Create a `.env` file in the project root:

```bash
cp .env.example .env
```

Edit `.env` and add your Supabase credentials:

```env
VITE_SUPABASE_URL=https://your-project.supabase.co
VITE_SUPABASE_ANON_KEY=your-anon-key-here
VITE_APP_PIN=1234
```

**Change the PIN!** Replace `1234` with your desired 4-6 digit PIN.

### 4. Run Development Server

```bash
npm run dev
```

Visit [http://localhost:3000](http://localhost:3000)

Default PIN: `1234` (or whatever you set in `.env`)

## 📦 Deployment to Vercel

### Option 1: Vercel CLI (Recommended)

```bash
# Install Vercel CLI
npm install -g vercel

# Deploy
vercel

# Follow prompts:
# - Link to existing project or create new
# - Set environment variables when prompted
```

### Option 2: Vercel Dashboard

1. Push your code to GitHub/GitLab/Bitbucket
2. Go to [https://vercel.com](https://vercel.com)
3. Click "Add New Project"
4. Import your repository
5. Configure project:
   - **Framework Preset**: Vite
   - **Build Command**: `npm run build`
   - **Output Directory**: `dist`
6. Add Environment Variables:
   - `VITE_SUPABASE_URL`
   - `VITE_SUPABASE_ANON_KEY`
   - `VITE_APP_PIN`
7. Click "Deploy"

Your app will be live at `https://your-project.vercel.app`

## 🎮 Usage Guide

### First Time Setup

1. **Enter PIN** - Use the PIN you configured (default: 1234)
2. **Add Family Members**:
   - Go to Settings (gear icon or Profile tab on mobile)
   - Click "Add Family Member"
   - Enter name, choose color, select age category
   - Optional: Upload avatar image
3. **Select Current User** - Click your avatar in the top bar to switch users

### Creating Tasks

1. Go to **Tasks** page
2. Click "Add Task" button
3. Fill in details:
   - **Title**: e.g., "Clean Kitchen"
   - **Room**: Kitchen, Bathroom, etc.
   - **Task Type**: Deep Clean, Quick Tidy, etc.
   - **Assign To**: Select family member
   - **Priority**: High, Medium, Low
   - **Duration**: Estimated minutes
   - **Recurrence**: One-time or recurring
4. Save task

### Recurring Task Examples

- **Daily**: Every day at specified time
- **Weekly**: Every Monday (or any day)
- **Bi-weekly**: Every 2 weeks
- **Monthly**: 15th of every month
- **Advanced**: "First Tuesday of every month"

### Managing Supplies

1. Go to **Inventory** page
2. Add supplies with:
   - Name, category, quantity
   - Minimum quantity (for alerts)
   - Cost and purchase link
3. Get alerts when supplies run low
4. Generate shopping list automatically

### Completing Tasks

1. View today's tasks on **Dashboard**
2. Click task to see details
3. Mark as complete
4. Optionally add notes and actual time taken
5. Earn points and maintain streak!

## 🏗️ Project Structure

```
happy-house-app/
├── src/
│   ├── components/
│   │   ├── auth/              # PIN authentication
│   │   ├── family/            # Family member management
│   │   ├── tasks/             # Task components
│   │   ├── calendar/          # Calendar view components
│   │   ├── inventory/         # Supply management
│   │   ├── archive/           # Completion history
│   │   ├── common/            # Shared components
│   │   └── layout/            # App layout & navigation
│   ├── pages/                 # Page components
│   ├── store/                 # Zustand state stores
│   ├── hooks/                 # Custom React hooks
│   ├── lib/                   # Utilities & config
│   ├── types/                 # TypeScript types
│   └── main.tsx               # App entry point
├── supabase/
│   └── migrations/            # Database migrations
├── public/                    # Static assets
└── package.json
```

## 🛠️ Development Commands

```bash
# Start development server
npm run dev

# Type checking
npm run typecheck

# Build for production
npm run build

# Preview production build
npm run preview

# Lint code
npm run lint
```

## 🔧 Customization

### Change Theme Color

Edit `src/lib/theme.ts` and modify the `primaryColor`:

```typescript
primaryColor: '#1976d2' // Change to any hex color
```

### Change PIN

Update `VITE_APP_PIN` in your `.env` file or Vercel environment variables.

### Add Custom Room Types

Edit `src/types/index.ts` and add to the `ROOMS` constant:

```typescript
export const ROOMS = [
  'Kitchen',
  'Bathroom',
  // Add your custom rooms here
  'Garage',
  'Basement',
] as const
```

## 📱 Mobile Experience

The app is **mobile-first** and includes:
- Bottom navigation for easy thumb access
- Swipe gestures for task management
- Responsive design that adapts to all screen sizes
- Touch-optimized UI elements
- Fast performance on mobile networks

## 🔒 Security Notes

This app is designed for **single-household use** with PIN protection:
- No user authentication/registration system
- Simple PIN-based access control
- Anyone with the PIN can access all data
- Suitable for trusted home network environments
- Not recommended for multi-household deployments

To enhance security:
1. Use a strong PIN (6+ digits)
2. Deploy behind home network firewall
3. Use HTTPS (Vercel provides this automatically)
4. Keep Supabase API keys secret

## 🐛 Troubleshooting

### Can't Connect to Supabase
- Verify `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` are correct
- Check Supabase project is active (not paused)
- Ensure database migration was run successfully

### Avatar Upload Not Working
- Verify `avatars` storage bucket exists in Supabase
- Check bucket is set to **Public**
- Confirm Supabase storage API is enabled

### Tasks Not Appearing
- Check browser console for errors
- Verify data exists in Supabase Tables
- Ensure family member is selected (click avatar to switch)

### Deployment Issues
- Verify all environment variables are set in Vercel
- Check build logs for errors
- Ensure Node.js version is 18+

## 🚧 Roadmap

### Phase 1 (Current)
- ✅ Core task management
- ✅ Recurring tasks with rrule
- ✅ Family member system
- ✅ Inventory management
- ✅ Basic dashboard

### Phase 2 (Planned)
- 🎮 Full gamification (points, badges, leaderboard)
- 📱 PWA support with offline mode
- 🔔 Push notifications
- 📊 Advanced analytics and reports
- 🎨 Theme customization UI
- 🗣️ Voice input for tasks

## 📄 License

MIT License - feel free to use for personal projects

## 🤝 Support

For issues or questions:
1. Check this README
2. Review Supabase and Vercel documentation
3. Open an issue on GitHub

---

Built with ❤️ for happy, organized households!
