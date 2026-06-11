-- ═══════════════════════════════════════════════════════════════════════════
-- ANKIT KUSHWAHA PORTFOLIO — SUPABASE DATABASE SCHEMA
-- Run this entire file in: Supabase Dashboard → SQL Editor → New Query
-- ═══════════════════════════════════════════════════════════════════════════


-- ─── 1. PROJECTS TABLE ──────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS public.projects (
  id             BIGSERIAL PRIMARY KEY,
  title          TEXT        NOT NULL,
  slug           TEXT        UNIQUE NOT NULL,
  description    TEXT,
  image_url      TEXT,
  tech_stack     TEXT[]      DEFAULT '{}',
  live_url       TEXT,
  github_url     TEXT,
  category       TEXT        DEFAULT 'React',
  featured       BOOLEAN     DEFAULT false,
  published      BOOLEAN     DEFAULT true,
  display_order  INTEGER     DEFAULT 0,
  created_at     TIMESTAMPTZ DEFAULT NOW(),
  updated_at     TIMESTAMPTZ DEFAULT NOW()
);

-- Auto-update updated_at on row change
CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER projects_updated_at
  BEFORE UPDATE ON public.projects
  FOR EACH ROW EXECUTE FUNCTION update_updated_at();


-- ─── 2. CONTACT MESSAGES TABLE ──────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS public.contact_messages (
  id          BIGSERIAL PRIMARY KEY,
  name        TEXT        NOT NULL,
  email       TEXT        NOT NULL,
  subject     TEXT,
  message     TEXT        NOT NULL,
  read        BOOLEAN     DEFAULT false,
  created_at  TIMESTAMPTZ DEFAULT NOW()
);


-- ─── 3. ROW LEVEL SECURITY ──────────────────────────────────────────────────

-- Enable RLS on both tables
ALTER TABLE public.projects         ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.contact_messages ENABLE ROW LEVEL SECURITY;


-- Projects: anyone can READ published projects
CREATE POLICY "Public can view published projects"
  ON public.projects
  FOR SELECT
  USING (published = true);

-- Projects: only authenticated admin can INSERT / UPDATE / DELETE
CREATE POLICY "Admin can manage projects"
  ON public.projects
  FOR ALL
  USING (auth.role() = 'authenticated');


-- Contact messages: anyone can INSERT (submit the form)
CREATE POLICY "Anyone can submit contact message"
  ON public.contact_messages
  FOR INSERT
  WITH CHECK (true);

-- Contact messages: only authenticated admin can READ / UPDATE (mark read)
CREATE POLICY "Admin can read contact messages"
  ON public.contact_messages
  FOR SELECT
  USING (auth.role() = 'authenticated');

CREATE POLICY "Admin can update contact messages"
  ON public.contact_messages
  FOR UPDATE
  USING (auth.role() = 'authenticated');


-- ─── 4. STORAGE BUCKET ──────────────────────────────────────────────────────

-- Create storage bucket for project images
INSERT INTO storage.buckets (id, name, public)
VALUES ('project-images', 'project-images', true)
ON CONFLICT (id) DO NOTHING;

-- Allow anyone to view images
CREATE POLICY "Public can view project images"
  ON storage.objects
  FOR SELECT
  USING (bucket_id = 'project-images');

-- Allow only authenticated admin to upload
CREATE POLICY "Admin can upload project images"
  ON storage.objects
  FOR INSERT
  WITH CHECK (bucket_id = 'project-images' AND auth.role() = 'authenticated');

-- Allow admin to delete images
CREATE POLICY "Admin can delete project images"
  ON storage.objects
  FOR DELETE
  USING (bucket_id = 'project-images' AND auth.role() = 'authenticated');


-- ─── 5. SEED — SAMPLE PROJECTS ──────────────────────────────────────────────

INSERT INTO public.projects
  (title, slug, description, tech_stack, category, featured, published, display_order)
VALUES
  (
    'E-Commerce Platform',
    'ecommerce-platform',
    'A full-featured Shopify-based e-commerce store with custom theme, cart functionality, and seamless checkout experience optimised for conversion.',
    ARRAY['Shopify', 'Liquid', 'JavaScript', 'CSS3'],
    'E-Commerce', true, true, 1
  ),
  (
    'Corporate Website',
    'corporate-website',
    'Modern WordPress corporate website with custom ACF fields, blog module, and technical SEO optimisation for a business client.',
    ARRAY['WordPress', 'PHP', 'ACF', 'MySQL'],
    'WordPress', true, true, 2
  ),
  (
    'React Portfolio',
    'react-portfolio',
    'This very portfolio! Built with React.js + Vite, Tailwind CSS, Framer Motion animations, and a Supabase backend for dynamic content.',
    ARRAY['React.js', 'Vite', 'Tailwind CSS', 'Supabase', 'Framer Motion'],
    'React', true, true, 3
  ),
  (
    'Task Management App',
    'task-manager',
    'Full-stack task manager with authentication, CRUD operations, drag-and-drop columns, and PostgreSQL persistence via Supabase.',
    ARRAY['React.js', 'Node.js', 'PostgreSQL', 'JWT'],
    'React', false, true, 4
  );


-- ─── 6. VERIFY ──────────────────────────────────────────────────────────────

SELECT 'projects' AS table_name,      COUNT(*) FROM public.projects
UNION ALL
SELECT 'contact_messages',             COUNT(*) FROM public.contact_messages;
