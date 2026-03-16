-- Migration: Add 'closed' status to orders table
-- This fixes the constraint that was missing the 'closed' status

-- Drop the existing constraint and recreate with 'closed' included
ALTER TABLE orders DROP CONSTRAINT IF EXISTS orders_status_check;

ALTER TABLE orders ADD CONSTRAINT orders_status_check 
  CHECK (status IN ('received', 'preparing', 'ready', 'delivered', 'cancelled', 'closed'));

-- Also add discount column if not exists (for consistency with API)
ALTER TABLE orders ADD COLUMN IF NOT EXISTS discount DECIMAL(12, 2) DEFAULT 0;
