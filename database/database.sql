-- CREATE DATABASE + CREATE TABLE : 

-- create DATABASE money_tracker :
DROP DATABASE IF EXISTS money_tracker;
CREATE DATABASE IF NOT EXISTS money_tracker CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE money_tracker;

-- create table categories : 
CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    type BOOLEAN DEFAULT 0,
    description VARCHAR(255)
);


-- create table transactions :
CREATE TABLE IF NOT EXISTS transactions(
    id INT AUTO_INCREMENT PRIMARY KEY UNIQUE,
    amount DECIMAL(10, 2) NOT NULL CHECK (amount > 0),
    description VARCHAR(255) NOT NULL,
    type ENUM('income', 'expense') NOT NULL DEFAULT 'income',
    transaction_date DATETIME NOT NULL,
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

DESCRIBE categories;
DESCRIBE transactions;
