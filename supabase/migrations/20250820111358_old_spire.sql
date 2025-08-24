/*
  # Fix properties insert policy

  1. Security
    - Add INSERT policy for admin user to properties table
    - Allow admin (olandrry@gmail.com) to insert new properties
*/

-- Add INSERT policy for admin user
CREATE POLICY "Admin can insert properties"
  ON properties
  FOR INSERT
  TO public
  WITH CHECK (auth.email() = 'olandrry@gmail.com'::text);