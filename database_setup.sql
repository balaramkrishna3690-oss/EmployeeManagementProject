CREATE DATABASE IF NOT EXISTS ems_db;
USE ems_db;

CREATE TABLE IF NOT EXISTS employee (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary DOUBLE
);

-- Optional: Insert some dummy data
-- INSERT INTO employee (name, email, department, salary) VALUES ('John Doe', 'john@example.com', 'IT', 75000);
