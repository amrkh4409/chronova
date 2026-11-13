-- Add subscription date columns to users table

-- Add subscription_start_date column
ALTER TABLE users 
ADD COLUMN IF NOT EXISTS subscription_start_date TIMESTAMPTZ;

-- Add subscription_expiry_date column
ALTER TABLE users 
ADD COLUMN IF NOT EXISTS subscription_expiry_date TIMESTAMPTZ;

-- Add comment to columns
COMMENT ON COLUMN users.subscription_start_date IS 'Date when user subscription started';
COMMENT ON COLUMN users.subscription_expiry_date IS 'Date when user subscription expires';

-- Create index for faster queries on expiry date
CREATE INDEX IF NOT EXISTS idx_users_subscription_expiry 
ON users(subscription_expiry_date) 
WHERE subscription_expiry_date IS NOT NULL;

-- Create index for subscription type (useful for filtering)
CREATE INDEX IF NOT EXISTS idx_users_subscription_type 
ON users(subscription_type);

-- Optional: Create a view for users with active subscriptions
CREATE OR REPLACE VIEW active_subscriptions AS
SELECT 
    uid,
    email,
    full_name,
    subscription_type,
    subscription_start_date,
    subscription_expiry_date,
    (subscription_expiry_date - NOW()) AS time_remaining,
    EXTRACT(DAY FROM (subscription_expiry_date - NOW())) AS days_remaining
FROM users
WHERE subscription_expiry_date IS NOT NULL 
  AND subscription_expiry_date > NOW()
ORDER BY subscription_expiry_date ASC;

-- Optional: Create a view for expired subscriptions
CREATE OR REPLACE VIEW expired_subscriptions AS
SELECT 
    uid,
    email,
    full_name,
    subscription_type,
    subscription_start_date,
    subscription_expiry_date,
    (NOW() - subscription_expiry_date) AS time_expired,
    EXTRACT(DAY FROM (NOW() - subscription_expiry_date)) AS days_expired
FROM users
WHERE subscription_expiry_date IS NOT NULL 
  AND subscription_expiry_date < NOW()
ORDER BY subscription_expiry_date DESC;

-- Optional: Create a view for expiring soon (within 7 days)
CREATE OR REPLACE VIEW expiring_soon_subscriptions AS
SELECT 
    uid,
    email,
    full_name,
    subscription_type,
    subscription_start_date,
    subscription_expiry_date,
    EXTRACT(DAY FROM (subscription_expiry_date - NOW())) AS days_remaining
FROM users
WHERE subscription_expiry_date IS NOT NULL 
  AND subscription_expiry_date > NOW()
  AND subscription_expiry_date <= (NOW() + INTERVAL '7 days')
ORDER BY subscription_expiry_date ASC;

-- Optional: Function to check if subscription is active
CREATE OR REPLACE FUNCTION is_subscription_active(user_uid UUID)
RETURNS BOOLEAN AS $$
DECLARE
    expiry_date TIMESTAMPTZ;
BEGIN
    SELECT subscription_expiry_date INTO expiry_date
    FROM users
    WHERE uid = user_uid;
    
    IF expiry_date IS NULL THEN
        RETURN FALSE;
    END IF;
    
    RETURN expiry_date > NOW();
END;
$$ LANGUAGE plpgsql;

-- Optional: Function to get days remaining
CREATE OR REPLACE FUNCTION get_subscription_days_remaining(user_uid UUID)
RETURNS INTEGER AS $$
DECLARE
    expiry_date TIMESTAMPTZ;
    days_remaining INTEGER;
BEGIN
    SELECT subscription_expiry_date INTO expiry_date
    FROM users
    WHERE uid = user_uid;
    
    IF expiry_date IS NULL THEN
        RETURN NULL;
    END IF;
    
    IF expiry_date < NOW() THEN
        RETURN 0;
    END IF;
    
    days_remaining := EXTRACT(DAY FROM (expiry_date - NOW()));
    RETURN days_remaining;
END;
$$ LANGUAGE plpgsql;

-- Grant permissions (adjust as needed for your setup)
GRANT SELECT ON active_subscriptions TO authenticated;
GRANT SELECT ON expired_subscriptions TO authenticated;
GRANT SELECT ON expiring_soon_subscriptions TO authenticated;
GRANT EXECUTE ON FUNCTION is_subscription_active(UUID) TO authenticated;
GRANT EXECUTE ON FUNCTION get_subscription_days_remaining(UUID) TO authenticated;
