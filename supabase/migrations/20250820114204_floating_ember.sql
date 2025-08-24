/*
  # Add property images support

  1. Schema Changes
    - Add images column to properties table to store array of image URLs
    - Update existing properties to have images array

  2. Storage
    - Create storage bucket for property images
    - Set up RLS policies for image uploads
*/

-- Add images column to properties table
ALTER TABLE properties 
ADD COLUMN IF NOT EXISTS images text[] DEFAULT '{}';

-- Update existing properties to move single image_url to images array
UPDATE properties 
SET images = CASE 
  WHEN image_url IS NOT NULL AND image_url != '' 
  THEN ARRAY[image_url] 
  ELSE '{}' 
END
WHERE images = '{}' OR images IS NULL;

-- Create storage bucket for property images
INSERT INTO storage.buckets (id, name, public)
VALUES ('property-images', 'property-images', true)
ON CONFLICT (id) DO NOTHING;

-- Allow public access to view images
CREATE POLICY "Public can view property images"
ON storage.objects FOR SELECT
TO public
USING (bucket_id = 'property-images');

-- Allow authenticated users to upload images
CREATE POLICY "Authenticated users can upload property images"
ON storage.objects FOR INSERT
TO authenticated
WITH CHECK (bucket_id = 'property-images');

-- Allow admin to delete images
CREATE POLICY "Admin can delete property images"
ON storage.objects FOR DELETE
TO authenticated
USING (
  bucket_id = 'property-images' 
  AND (SELECT auth.email()) = 'olandrry@gmail.com'
);