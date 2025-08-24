/*
  # Fix admin properties policy

  1. Security Changes
    - Drop the existing complex policy that causes permission errors
    - Create a simple policy that checks email directly from JWT token
    - Allow admin user to insert, update, and delete properties

  2. Changes
    - Remove policy that queries users table (causes permission denied)
    - Add simple email-based policy for admin operations
*/

-- Drop the existing problematic policy
DROP POLICY IF EXISTS "Admin can insert properties" ON properties;

-- Create a simple policy for admin operations using JWT email
CREATE POLICY "Admin can manage properties"
  ON properties
  FOR ALL
  TO public
  USING (
    COALESCE(
      current_setting('request.jwt.claims', true)::json->>'email',
      ''
    ) = 'olandrry@gmail.com'
  )
  WITH CHECK (
    COALESCE(
      current_setting('request.jwt.claims', true)::json->>'email',
      ''
    ) = 'olandrry@gmail.com'
  );