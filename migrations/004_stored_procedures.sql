DELIMITER //

-- VULNERABILITY: SQL Injection in stored procedure via CONCAT
CREATE PROCEDURE IF NOT EXISTS search_transactions(
  IN p_merchant_id VARCHAR(50),
  IN p_start_date VARCHAR(20),
  IN p_end_date VARCHAR(20)
)
BEGIN
  SET @sql = CONCAT(
    'SELECT * FROM transactions WHERE merchant_id = ''',
    p_merchant_id,
    ''' AND created_at BETWEEN ''',
    p_start_date,
    ''' AND ''',
    p_end_date, ''''
  );
  PREPARE stmt FROM @sql;
  EXECUTE stmt;
  DEALLOCATE PREPARE stmt;
END //

-- FIXED: Procedure that returns masked card data (CVV removed, card number masked)
CREATE PROCEDURE IF NOT EXISTS get_transaction_details(
  IN p_transaction_id INT
)
BEGIN
  SELECT id, 
         CONCAT('****-****-****-', RIGHT(card_number, 4)) AS card_number,
         card_expiry, 
         cardholder_name, 
         amount, 
         currency, 
         status, 
         created_at
  FROM transactions 
  WHERE id = p_transaction_id;
END //

-- VULNERABILITY: Dynamic SQL for user lookup
CREATE PROCEDURE IF NOT EXISTS find_user(
  IN p_search VARCHAR(255)
)
BEGIN
  SET @query = CONCAT('SELECT * FROM users WHERE username LIKE ''%', p_search, '%'' OR email LIKE ''%', p_search, '%''');
  PREPARE stmt FROM @query;
  EXECUTE stmt;
  DEALLOCATE PREPARE stmt;
END //

DELIMITER ;