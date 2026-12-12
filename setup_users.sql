CREATE USER IF NOT EXISTS 'admin'@'localhost' IDENTIFIED BY 'ЗАМЕНИТЕ_ПАРОЛЬ_ADMIN';
GRANT ALL PRIVILEGES ON pm07_v04.* TO 'admin'@'localhost' WITH GRANT OPTION;
CREATE USER IF NOT EXISTS 'app_user'@'localhost' IDENTIFIED BY 'ЗАМЕНИТЕ_ПАРОЛЬ_APP';
GRANT SELECT, INSERT, UPDATE, DELETE ON pm07_v04.* TO 'app_user'@'localhost';
CREATE USER IF NOT EXISTS 'readonly'@'localhost' IDENTIFIED BY 'ЗАМЕНИТЕ_ПАРОЛЬ_READONLY';
GRANT SELECT ON pm07_v04.* TO 'readonly'@'localhost';
FLUSH PRIVILEGES;
