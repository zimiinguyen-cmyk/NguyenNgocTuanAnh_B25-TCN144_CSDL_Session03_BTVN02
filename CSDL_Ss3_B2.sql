CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

DROP TABLE IF EXISTS PRODUCTS;

CREATE TABLE PRODUCTS (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    OriginalPrice DECIMAL(18, 2)
);

INSERT INTO PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
VALUES
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

SELECT * FROM PRODUCTS;

UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9;

UPDATE PRODUCTS
SET OriginalPrice = 20000000 WHERE ProductID = 1;

UPDATE PRODUCTS
SET OriginalPrice = 15000000 WHERE ProductID = 2;

UPDATE PRODUCTS
SET OriginalPrice = 10000 WHERE ProductID = 3;

UPDATE PRODUCTS
SET OriginalPrice = 28000 WHERE ProductID = 4;

UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';

SELECT * FROM PRODUCTS;