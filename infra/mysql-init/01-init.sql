-- Create application database-- Create application database

CREATE DATABASE IF NOT EXISTS employee_db;CREATE DATABASE IF NOT EXISTS employee_db;



-- Create app user (CRUD access on employee_db only)-- Create app user (CRUD access on employee_db only)

CREATE USER IF NOT EXISTS 'app_usr'@'%' IDENTIFIED WITH mysql_native_password BY 'dbpass';CREATE USER IF NOT EXISTS '${APP_DB_USER}'@'%' IDENTIFIED BY '${APP_DB_PASSWORD}';

GRANT ALL PRIVILEGES ON employee_db.* TO 'app_usr'@'%';GRANT ALL PRIVILEGES ON employee_db.* TO '${APP_DB_USER}'@'%';

FLUSH PRIVILEGES;

-- Create replication user

-- Create replication userCREATE USER IF NOT EXISTS 'replication_user'@'%' IDENTIFIED BY '${MYSQL_REPL_PASSWORD}';

CREATE USER IF NOT EXISTS 'replication_user'@'%' IDENTIFIED WITH mysql_native_password BY 'groot';GRANT REPLICATION SLAVE ON *.* TO 'replication_user'@'%';

GRANT REPLICATION SLAVE ON *.* TO 'replication_user'@'%';

FLUSH PRIVILEGES;-- Make sure privileges apply
FLUSH PRIVILEGES;

-- Create employee table (basic schema)
USE employee_db;
CREATE TABLE IF NOT EXISTS employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(20),
    salary DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
