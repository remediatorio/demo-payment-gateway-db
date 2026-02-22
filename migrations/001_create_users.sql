CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(255) NOT NULL,
  -- VULNERABILITY: Storing passwords in plain text (no hashing)
  password VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL,
  role VARCHAR(50) DEFAULT 'user',
  -- VULNERABILITY: Storing PII without encryption
  ssn VARCHAR(11),
  date_of_birth DATE,
  phone_number VARCHAR(20),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- VULNERABILITY: Default admin with weak password
INSERT INTO users (username, password, email, role)
VALUES ('admin', 'admin123', 'admin@paymentgateway.com', 'admin')
ON DUPLICATE KEY UPDATE password = 'admin123';

INSERT INTO users (username, password, email, role)
VALUES ('support', 'support2024', 'support@paymentgateway.com', 'support')
ON DUPLICATE KEY UPDATE password = 'support2024';
