-- Seed data with realistic but fake payment info
-- VULNERABILITY: Test data with real-looking card numbers
INSERT INTO transactions (card_number, cvv, card_expiry, cardholder_name, amount, currency, merchant_id, status) VALUES
('4532015112830366', '123', '12/2026', 'John Smith', 299.99, 'USD', 'MERCH001', 'completed'),
('5425233430109903', '456', '03/2027', 'Jane Doe', 1500.00, 'USD', 'MERCH001', 'completed'),
('4716108999716531', '789', '06/2025', 'Bob Wilson', 49.99, 'USD', 'MERCH002', 'pending'),
('5425233430109903', '321', '09/2026', 'Alice Brown', 750.00, 'EUR', 'MERCH002', 'refunded');
