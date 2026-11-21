-- =============================================
-- BankEase Database Schema for MySQL / MariaDB
-- =============================================

CREATE DATABASE IF NOT EXISTS mysql;
USE mysql;

-- 1. Customer Sign-up Table
CREATE TABLE IF NOT EXISTS custsignup (
    name VARCHAR(100),
    mailId VARCHAR(100),
    contact VARCHAR(20),
    dOB VARCHAR(50),
    gender VARCHAR(20),
    custId VARCHAR(50) PRIMARY KEY,
    password VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(50)
);

-- 2. Staff / Admin Authentication Table
CREATE TABLE IF NOT EXISTS authtable (
    id VARCHAR(50) PRIMARY KEY,
    password VARCHAR(100)
);

-- Insert default admin account if not already exists
INSERT INTO authtable (id, password)
VALUES ('admin', 'admin123')
ON DUPLICATE KEY UPDATE password='admin123';

-- 3. Customer Amount Withdrawal / Deposit Request Table
CREATE TABLE IF NOT EXISTS custamtwith (
    custId VARCHAR(50),
    custName VARCHAR(100),
    custcontact VARCHAR(20),
    custamount VARCHAR(50),
    custmethod VARCHAR(50),
    custaddress VARCHAR(255),
    custpassword VARCHAR(100)
);

-- 4. Customer Contact / General Enquiry Table
CREATE TABLE IF NOT EXISTS custcomplain (
    name VARCHAR(100),
    email VARCHAR(100),
    contact VARCHAR(20),
    complain TEXT
);

-- 5. Customer Complaints Table (with status tracking)
CREATE TABLE IF NOT EXISTS custcomplain1 (
    custname VARCHAR(100),
    custcontact VARCHAR(20),
    complain TEXT,
    dateofcomplain VARCHAR(50),
    status VARCHAR(50) DEFAULT 'Under Work'
);

-- 6. Customer Feedback Table
CREATE TABLE IF NOT EXISTS custfeedback (
    name VARCHAR(100),
    email VARCHAR(100),
    contact VARCHAR(20),
    feedback TEXT
);

-- 7. Army / Security Guard Job Application Table
CREATE TABLE IF NOT EXISTS armysignup (
    name VARCHAR(100),
    mailId VARCHAR(100),
    contact VARCHAR(20),
    dOB VARCHAR(50),
    gender VARCHAR(20),
    armyrank VARCHAR(50),
    address VARCHAR(255),
    city VARCHAR(50)
);
