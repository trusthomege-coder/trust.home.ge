/*
  # Fix properties table RLS policy for admin inserts

  1. Security Changes
    - Add INSERT policy for admin user to properties table
    - Allow admin to insert new properties
    - Keep existing SELECT policy for public access
    - Keep existing ALL policy for admin modifications

  2. Changes Made
    - Create new INSERT policy specifically for admin user
    - Ensure admin can add new properties without RLS violations
*/

-- Add INSERT policy for admin user
CREATE POLICY "Admin can insert properties"
  ON properties
  FOR INSERT
  TO public
  WITH CHECK ((jwt() ->> 'email'::text) = 'olandrry@gmail.com'::text);