-- PADOS MVP Database Schema

-- Bersihkan schema lama (Drop all existing tables and types)
DROP TABLE IF EXISTS public.place_confirmations CASCADE;
DROP TABLE IF EXISTS public.places CASCADE;
DROP TABLE IF EXISTS public.categories CASCADE;
DROP TABLE IF EXISTS public.users CASCADE;

DROP TYPE IF EXISTS place_category CASCADE;
DROP TYPE IF EXISTS place_status CASCADE;
DROP TYPE IF EXISTS confirmation_type CASCADE;

-- Enable PostGIS for geospatial indexing
CREATE EXTENSION IF NOT EXISTS postgis;

-- 1. Tabel users (extended profile from auth.users)
CREATE TABLE public.users (
  id UUID REFERENCES auth.users(id) ON DELETE CASCADE PRIMARY KEY,
  email TEXT UNIQUE NOT NULL,
  full_name TEXT,
  avatar_url TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Index for users
CREATE INDEX idx_users_email ON public.users(email);

-- Enable RLS for users
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Public profiles are viewable by everyone."
  ON public.users FOR SELECT
  USING ( true );

CREATE POLICY "Users can insert their own profile."
  ON public.users FOR INSERT
  WITH CHECK ( auth.uid() = id );

CREATE POLICY "Users can update own profile."
  ON public.users FOR UPDATE
  USING ( auth.uid() = id );

-- 2. Enum Types
CREATE TYPE place_status AS ENUM ('Buka', 'Tutup', 'Tidak Diketahui');
CREATE TYPE confirmation_type AS ENUM ('masih_buka', 'tutup_sementara', 'tutup_permanen', 'info_tidak_akurat');

-- 3. Tabel categories
CREATE TABLE public.categories (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT UNIQUE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Enable RLS for categories
ALTER TABLE public.categories ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Categories are viewable by everyone."
  ON public.categories FOR SELECT
  USING ( true );

-- Insert initial categories
INSERT INTO public.categories (name) VALUES
  ('Makanan'),
  ('Minuman'),
  ('Bengkel'),
  ('Apotek'),
  ('Minimarket'),
  ('Fotokopi'),
  ('Laundry');

-- 4. Tabel places
CREATE TABLE public.places (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  category_id UUID REFERENCES public.categories(id) NOT NULL,
  address TEXT NOT NULL,
  description TEXT,
  phone_number TEXT,
  lat DOUBLE PRECISION,
  lng DOUBLE PRECISION,
  location GEOGRAPHY(POINT, 4326), -- PostGIS geography column
  current_status place_status DEFAULT 'Tidak Diketahui',
  status_updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()),
  created_by UUID REFERENCES public.users(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Function to automatically update geography column when lat/lng change
CREATE OR REPLACE FUNCTION update_location_column()
RETURNS TRIGGER AS $$
BEGIN
  IF NEW.lat IS NOT NULL AND NEW.lng IS NOT NULL THEN
    NEW.location = ST_SetSRID(ST_MakePoint(NEW.lng, NEW.lat), 4326)::geography;
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_location
BEFORE INSERT OR UPDATE ON public.places
FOR EACH ROW
EXECUTE FUNCTION update_location_column();

-- Indexes for places
CREATE INDEX idx_places_name ON public.places USING gin (to_tsvector('indonesian', name));
CREATE INDEX idx_places_category_id ON public.places(category_id);
CREATE INDEX idx_places_status ON public.places(current_status);
CREATE INDEX idx_places_location ON public.places USING gist (location);

-- Enable RLS for places
ALTER TABLE public.places ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Places are viewable by everyone."
  ON public.places FOR SELECT
  USING ( true );

CREATE POLICY "Authenticated users can insert places."
  ON public.places FOR INSERT
  WITH CHECK ( auth.role() = 'authenticated' );

CREATE POLICY "Authenticated users can update place status."
  ON public.places FOR UPDATE
  USING ( auth.role() = 'authenticated' );

-- 5. Tabel place_confirmations
CREATE TABLE public.place_confirmations (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  place_id UUID REFERENCES public.places(id) ON DELETE CASCADE,
  user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
  conf_type confirmation_type NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Indexes for confirmations
CREATE INDEX idx_confirmations_place_id ON public.place_confirmations(place_id);
CREATE INDEX idx_confirmations_user_id ON public.place_confirmations(user_id);
CREATE INDEX idx_confirmations_created_at ON public.place_confirmations(created_at);

-- Enable RLS for confirmations
ALTER TABLE public.place_confirmations ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Confirmations viewable by everyone."
  ON public.place_confirmations FOR SELECT
  USING ( true );

CREATE POLICY "Authenticated users can insert confirmations."
  ON public.place_confirmations FOR INSERT
  WITH CHECK ( auth.uid() = user_id );

-- Function to handle new user signup in Auth and insert to public.users
CREATE OR REPLACE FUNCTION public.handle_new_user() 
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.users (id, email, full_name, avatar_url)
  VALUES (
    NEW.id,
    NEW.email,
    NEW.raw_user_meta_data->>'full_name',
    NEW.raw_user_meta_data->>'avatar_url'
  );
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger for new user signup
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE PROCEDURE public.handle_new_user();
