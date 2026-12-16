
-- Real Estate Lead Management Automation
-- PostgreSQL Database Schema

-- 1. Customers Table
CREATE TABLE customers (
    phone_number TEXT PRIMARY KEY,
    property_type TEXT,
    bhk INTEGER,
    area_sqft NUMERIC,
    location TEXT,
    budget NUMERIC,
    purchase_timeline TEXT,
    site_visit TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    lead_score INTEGER,
    priority TEXT,
    status TEXT DEFAULT 'new'
);

-- 2. Conversation History Table
CREATE TABLE conversation_history (
    id BIGSERIAL PRIMARY KEY,
    phone_number TEXT REFERENCES customers(phone_number),
    role TEXT NOT NULL,
    message TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
