-- db_setup.sql
-- Run these commands in your MySQL client (like MySQL Workbench or command line)

-- 1. Create the database
CREATE DATABASE IF NOT EXISTS testdb;

-- 2. Select the database to use
USE testdb;

-- 3. Create the student table
CREATE TABLE IF NOT EXISTS student (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL
);

-- 4. (Optional) Insert some dummy data to test
INSERT INTO student (name, age) VALUES ('Alice Johnson', 20);
INSERT INTO student (name, age) VALUES ('Bob Smith', 22);
