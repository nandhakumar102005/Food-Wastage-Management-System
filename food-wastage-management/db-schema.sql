CREATE DATABASE IF NOT EXISTS food_wastage_db;
USE food_wastage_db;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    role ENUM('DONOR','NGO','ADMIN') NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(256) NOT NULL,
    address VARCHAR(255),
    city VARCHAR(100),
    phone VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS donations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    donor_id INT NOT NULL,
    food_type VARCHAR(100) NOT NULL,
    quantity VARCHAR(50) NOT NULL,
    expiry DATETIME NOT NULL,
    status ENUM('AVAILABLE','REQUESTED','PICKED_UP','EXPIRED') DEFAULT 'AVAILABLE',
    city VARCHAR(100),
    CONSTRAINT fk_donations_donor FOREIGN KEY (donor_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ngo_id INT NOT NULL,
    donation_id INT NOT NULL,
    status ENUM('REQUESTED','APPROVED','REJECTED','COMPLETED') DEFAULT 'REQUESTED',
    created_at DATETIME NOT NULL,
    CONSTRAINT fk_requests_ngo FOREIGN KEY (ngo_id) REFERENCES users(id),
    CONSTRAINT fk_requests_donation FOREIGN KEY (donation_id) REFERENCES donations(id)
);

CREATE TABLE IF NOT EXISTS notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    message VARCHAR(255) NOT NULL,
    timestamp DATETIME NOT NULL,
    is_read TINYINT(1) DEFAULT 0,
    CONSTRAINT fk_notifications_user FOREIGN KEY (user_id) REFERENCES users(id)
);

