CHANGE REPLICATION SOURCE TO
  SOURCE_HOST='mysql-primary',
  SOURCE_USER='replication_user',
  SOURCE_PASSWORD='groot',
  SOURCE_AUTO_POSITION=1;



START SLAVE;-- Create ProxySQL monitor user
CREATE USER IF NOT EXISTS 'monitor'@'%' IDENTIFIED WITH mysql_native_password BY 'monitorpass';
GRANT REPLICATION CLIENT ON *.* TO 'monitor'@'%';
GRANT SELECT ON *.* TO 'monitor'@'%';

-- Optional: Create a read-only user (SELECT only)
CREATE USER IF NOT EXISTS 'readonly_user'@'%' IDENTIFIED BY 'readonly_pass';
GRANT SELECT ON employee_db.* TO 'readonly_user'@'%';

-- Make sure privileges apply
FLUSH PRIVILEGES;

-- Set read_only after all initialization is done
SET GLOBAL read_only = ON;
SET GLOBAL super_read_only = ON;
