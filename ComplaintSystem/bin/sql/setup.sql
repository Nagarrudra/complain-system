-- =============================================
-- Online Complaint Management System
-- Database Setup Script
-- Run this in MySQL before starting the app
-- =============================================

CREATE DATABASE IF NOT EXISTS complaint_db;
USE complaint_db;

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    role ENUM('USER', 'ADMIN') DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Complaints Table
CREATE TABLE IF NOT EXISTS complaints (
    id INT AUTO_INCREMENT PRIMARY KEY,
    complaint_no VARCHAR(20) NOT NULL UNIQUE,
    user_id INT NOT NULL,
    category VARCHAR(50) NOT NULL,
    subject VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    status ENUM('PENDING', 'IN_PROGRESS', 'RESOLVED', 'REJECTED') DEFAULT 'PENDING',
    priority ENUM('LOW', 'MEDIUM', 'HIGH') DEFAULT 'MEDIUM',
    admin_remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Insert default admin user (password: admin123)
INSERT INTO users (username, password, email, full_name, role) VALUES
('admin', 'admin123', 'admin@complaint.com', 'System Administrator', 'ADMIN');

-- Insert sample user (password: user123)
INSERT INTO users (username, password, email, full_name, phone, role) VALUES
('testuser', 'user123', 'user@test.com', 'Test User', '9876543210', 'USER');

-- Insert sample complaints
INSERT INTO complaints (complaint_no, user_id, category, subject, description, status, priority) VALUES
('CMP-2024-0001', 2, 'Road', 'Pothole on Main Street', 'There is a large pothole near the main intersection causing accidents.', 'PENDING', 'HIGH'),
('CMP-2024-0002', 2, 'Water', 'No water supply for 3 days', 'Our area has not received water supply for the past 3 days.', 'IN_PROGRESS', 'HIGH'),
('CMP-2024-0003', 2, 'Electricity', 'Street light not working', 'The street light near park has been broken for 2 weeks.', 'RESOLVED', 'LOW');

SELECT 'Database setup complete!' AS Message;
