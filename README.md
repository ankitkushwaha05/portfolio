# 🚀 Ankit Kushwaha — Premium Portfolio

A world-class, production-ready developer portfolio built with **React.js + Vite**, **Tailwind CSS**, **Framer Motion**, and **Supabase**.

---

## ✨ Features

| Feature | Detail |
|---|---|
| ⚡ Lightning fast | Vite build, code-splitting, lazy loading |
| 🎨 Glassmorphism UI | Dark/light mode, custom cursor, animated gradients |
| 📱 Fully responsive | Mobile-first, works on all screen sizes |
| 🗃️ Supabase backend | PostgreSQL DB, Auth, Storage — no server needed |
| 🔒 Admin panel | Protected route, manage projects + read messages |
| 📧 Contact form | Persists to Supabase, with toast notifications |
| 🔍 SEO ready | React Helmet, Open Graph, JSON-LD structured data |
| 🆓 100% free hosting | Vercel (frontend) + Supabase free tier (backend) |

---

## 📁 Folder Structure

```
portfolio/
├── public/
│   ├── favicon.svg
│   └── resume.pdf          ← Add your resume PDF here
│
├── src/
│   ├── components/
│   │   ├── layout/
│   │   │   ├── Layout.jsx      # Wraps all pages with Navbar + Footer
│   │   │   ├── Navbar.jsx      # Sticky nav with mobile menu + theme toggle
│   │   │   └── Footer.jsx      # Footer with social links
│   │   └── ui/
│   │       ├── CustomCursor.jsx    # Smooth animated cursor (desktop)
│   │       ├── PageWrapper.jsx     # Framer Motion page transition wrapper
│   │       └── SectionHeading.jsx  # Reusable animated section title
│   │
│   ├── pages/
│   │   ├── Home.jsx        # Hero, stats, services, CTA
│   │   ├── About.jsx       # Bio, education & experience timelines
│   │   ├── Skills.jsx      # Animated skill bars + tech cloud
│   │   ├── Projects.jsx    # Dynamic grid from Supabase + filter
│   │   ├── Experience.jsx  # Detailed professional timeline
│   │   ├── Contact.jsx     # Form → Supabase contact_messages
│   │   ├── Admin.jsx       # Protected admin dashboard
│   │   └── NotFound.jsx    # 404 page
│   │
│   ├── lib/
│   │   └── supabase.js     # Supabase client + all API functions
│   │
│   ├── styles/
│   │   └── globals.css     # CSS variables, glassmorphism, animations
│   │
│   ├── App.jsx             # Router + ThemeContext
│   └── main.jsx            # React root + providers
│
├── supabase-schema.sql     # Run this in Supabase SQL Editor
├── vercel.json             # SPA rewrites + security headers
├── tailwind.config.js
├── vite.config.js
└── .env.example            # Copy to .env and fill in credentials
```

---

## 🛠️ Local Setup

### 1. Clone & install

```bash
git clone https://github.com/YOUR_USERNAME/portfolio.git
cd portfolio
npm install
```

### 2. Set up Supabase

1. Go to [supabase.com](https://supabase.com) → **New Project**
2. Once created, open **SQL Editor** → paste the contents of `supabase-schema.sql` → **Run**
3. Go to **Settings → API** and copy:
   - **Project URL** (looks like `https://xxxx.supabase.co`)
   - **anon / public** key

### 3. Configure environment

```bash
cp .env.example .env
```

Edit `.env`:
```env
VITE_SUPABASE_URL=https://YOUR_PROJECT.supabase.co
VITE_SUPABASE_ANON_KEY=your-anon-key
```

### 4. Create admin user (for the Admin panel)

In Supabase Dashboard → **Authentication → Users → Invite user**  
Enter your email; you'll receive a magic link to set your password.

### 5. Add your resume

Place your `resume.pdf` in the `public/` folder.

### 6. Run dev server

```bash
npm run dev
```

Open [http://localhost:5173](http://localhost:5173) 🎉

---

## ☁️ Deployment (100% Free)

### Deploy to Vercel

1. Push your project to GitHub
2. Go to [vercel.com](https://vercel.com) → **Add New Project** → Import your repo
3. Add environment variables:
   - `VITE_SUPABASE_URL`
   - `VITE_SUPABASE_ANON_KEY`
4. Click **Deploy** — done!

> The `vercel.json` already handles SPA routing and security headers.

### Deploy to Netlify (alternative)

1. Push to GitHub
2. Go to [netlify.com](https://netlify.com) → **Import from Git**
3. Build command: `npm run build`  
   Publish directory: `dist`
4. Add the same environment variables
5. Create `public/_redirects` with:  
   ```
   /*  /index.html  200
   ```

---

## 🗃️ Supabase Tables

### `projects`

| Column | Type | Description |
|---|---|---|
| id | bigserial | Primary key |
| title | text | Project name |
| slug | text | URL-friendly unique identifier |
| description | text | Short project description |
| image_url | text | Cover image URL (from Storage) |
| tech_stack | text[] | Array of technologies used |
| live_url | text | Live demo link |
| github_url | text | GitHub repo link |
| category | text | Filter category (React, WordPress…) |
| featured | boolean | Show in featured section |
| published | boolean | Visible publicly |
| display_order | integer | Manual sort order |
| created_at | timestamptz | Auto-set on insert |
| updated_at | timestamptz | Auto-updated on change |

### `contact_messages`

| Column | Type | Description |
|---|---|---|
| id | bigserial | Primary key |
| name | text | Sender's name |
| email | text | Sender's email |
| subject | text | Message subject |
| message | text | Message body |
| read | boolean | Read status (admin panel) |
| created_at | timestamptz | Submission timestamp |

---

## 🎨 Customisation Guide

### Update personal info
- `src/pages/Home.jsx` — hero text, CTA
- `src/pages/About.jsx` — bio, education, experience data
- `src/pages/Skills.jsx` — skill names and percentages
- `src/pages/Experience.jsx` — detailed timeline
- `src/components/layout/Footer.jsx` — social links

### Change colour scheme
Edit CSS variables in `src/styles/globals.css`:
```css
:root {
  --color-accent: #00FFD1;   /* primary accent (teal) */
  --color-accent-2: #ADFF2F; /* secondary accent (lime) */
  --color-accent-3: #FF6B35; /* tertiary accent (orange) */
}
```

### Add a project via Admin panel
1. Navigate to `/admin`
2. Sign in with your Supabase credentials
3. Click **Add Project** → fill form → **Save**

---

## 🔧 Tech Stack

| Layer | Technology |
|---|---|
| Frontend framework | React.js 18 + Vite 5 |
| Styling | Tailwind CSS 3 + CSS Variables |
| Animations | Framer Motion 10 |
| Routing | React Router DOM 6 |
| Backend / DB | Supabase (PostgreSQL) |
| Auth | Supabase Auth |
| File storage | Supabase Storage |
| SEO | React Helmet Async |
| Notifications | React Hot Toast |
| Icons | Lucide React |
| Fonts | Syne + DM Sans + JetBrains Mono |
| Hosting | Vercel (free tier) |

---

## 📜 License

MIT — free to use and modify. If this helped you, a ⭐ on GitHub would mean a lot!

---

Built with ❤️ by **Ankit Kushwaha**
