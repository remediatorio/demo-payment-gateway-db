CREATE TABLE IF NOT EXISTS transactions (
  id INT AUTO_INCREMENT PRIMARY KEY,
  -- VULNERABILITY: Storing full card number (PCI DSS violation - Req 3.4)
  card_number VARCHAR(19) NOT NULL,
  -- VULNERABILITY: Storing CVV (PCI DSS violation - Req 3.2)
  cvv VARCHAR(4),
  card_expiry VARCHAR(7),
  cardholder_name VARCHAR(255),
  amount DECIMAL(10,2) NOT NULL,
  currency VARCHAR(3) DEFAULT 'USD',
  merchant_id VARCHAR(50) NOT NULL,
  status ENUM('pending', 'completed', 'failed', 'refunded') DEFAULT 'pending',
  refund_amount DECIMAL(10,2),
  -- VULNERABILITY: IP address stored without consent notice
  client_ip VARCHAR(45),
  user_agent TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- VULNERABILITY: No index on sensitive lookup fields allows full table scans
