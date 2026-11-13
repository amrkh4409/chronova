-- ⚡ Quick SQL Update for Provider & Subscription
-- Run this in your Supabase SQL Editor

-- Add new columns to existing users table
ALTER TABLE users ADD COLUMN IF NOT EXISTS provider TEXT DEFAULT 'email';
ALTER TABLE users ADD COLUMN IF NOT EXISTS subscription_type TEXT DEFAULT 'free';

-- Create index for faster subscription queries
CREATE INDEX IF NOT EXISTS idx_users_subscription ON users(subscription_type);

-- Verify the changes
SELECT column_name, data_type, column_default 
FROM information_schema.columns 
WHERE table_name = 'users'
ORDER BY ordinal_position;

-- ✅ Done! Your table now has provider and subscription_type columns
