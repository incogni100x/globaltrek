-- Migration script to add tax payment fields
-- Run this script on your existing database to add tax payment functionality

-- Create tax payment status enum
CREATE TYPE tax_payment_status AS ENUM (
  'paid',
  'unpaid',
  'pending'
);

-- Add tax payment columns to shipments table
ALTER TABLE shipments 
  ADD COLUMN tax_payment_status tax_payment_status,
  ADD COLUMN tax_rate DECIMAL(5, 2),
  ADD COLUMN tax_amount DECIMAL(12, 2),
  ADD COLUMN tax_country VARCHAR(100),
  ADD COLUMN brokerage_fee DECIMAL(12, 2),
  ADD COLUMN customs_duty_amount DECIMAL(12, 2);

