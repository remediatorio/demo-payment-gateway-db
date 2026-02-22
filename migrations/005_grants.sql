-- VULNERABILITY: Overly broad permissions
GRANT ALL PRIVILEGES ON payments.* TO 'app_user'@'%' IDENTIFIED BY 'AppUser2024!';
GRANT ALL PRIVILEGES ON payments.* TO 'readonly_user'@'%' IDENTIFIED BY 'ReadOnly123';

-- VULNERABILITY: Grant with GRANT OPTION allows privilege escalation
GRANT ALL PRIVILEGES ON *.* TO 'backup_user'@'%' IDENTIFIED BY 'BackupPass!' WITH GRANT OPTION;

-- VULNERABILITY: No row-level security - any user can see all data
GRANT SELECT ON payments.transactions TO 'report_user'@'%' IDENTIFIED BY 'Reports2024';
GRANT SELECT ON payments.users TO 'report_user'@'%';

FLUSH PRIVILEGES;
