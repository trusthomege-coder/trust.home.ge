/*
  # Create storage bucket for property images

  1. Storage
    - Create `property-images` bucket for storing property photos
    - Set up public access policies for viewing images
    - Set up authenticated user policies for uploading images

  2. Security
    - Public read access for all images
    - Admin-only upload/delete access
*/

-- Create storage bucket for property images
INSERT INTO storage.buckets (id, name, public)
VALUES ('property-images', 'property-images', true)
ON CONFLICT (id) DO NOTHING;

-- Allow public access to view images
CREATE POLICY "Public can view property images"
ON storage.objects FOR SELECT
TO public
USING (bucket_id = 'property-images');

-- Allow admin to upload images
CREATE POLICY "Admin can upload property images"
ON storage.objects FOR INSERT
TO authenticated
WITH CHECK (
  bucket_id = 'property-images' 
  AND (auth.email() = 'olandrry@gmail.com')
);

-- Allow admin to delete images
CREATE POLICY "Admin can delete property images"
ON storage.objects FOR DELETE
TO authenticated
USING (
  bucket_id = 'property-images' 
  AND (auth.email() = 'olandrry@gmail.com')
);