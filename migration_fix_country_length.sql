-- Migration script to fix country field length
-- Run this script on your existing database to fix the VARCHAR(10) constraint error

-- Alter sender_country column to allow longer country names
ALTER TABLE shipments 
  ALTER COLUMN sender_country TYPE VARCHAR(100);

-- Alter receiver_country column to allow longer country names
ALTER TABLE shipments 
  ALTER COLUMN receiver_country TYPE VARCHAR(100);

