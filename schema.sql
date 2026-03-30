CREATE DATABASE IF NOT EXISTS complaintdb;
USE complaintdb;

-- Create the users table first so complaints can reference it
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'User',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS complaints (
    id INT AUTO_INCREMENT PRIMARY KEY,
    userName VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    subject VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    status VARCHAR(50) DEFAULT 'Open',
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    user_id INT,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Optional: seed data for complaints
INSERT INTO complaints (userName, email, subject, description, status)
VALUES
  ('Alice', 'alice@example.com', 'Login issue', 'I cannot log in to my account.', 'Open'),
  ('Bob', 'bob@example.com', 'Payment not processed', 'My creditcard is charged but the order failed.', 'In Progress');

-- Seed data for Admin User
-- Password is 'admin123', hashed with BCrypt
INSERT INTO users (username, password_hash, role)
VALUES ('admin', '$2a$10$btolEYHUl3hmm34QA/.yneATZI4GjUXTXjoVNFAAqnyoLI7UpERFO', 'Admin');
