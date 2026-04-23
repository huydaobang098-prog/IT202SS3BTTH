CREATE DATABASE shop_db;
USE shop_db;


CREATE TABLE products (
    ProductID VARCHAR(10) PRIMARY KEY,
    ProductName VARCHAR(255) NOT NULL,
    Size VARCHAR(10) NOT NULL,
    Price DECIMAL(10,2) CHECK (Price >= 0)
);


INSERT INTO products (ProductID, ProductName, Size, Price) VALUES
('P01', 'Áo sơ mi trắng', 'L', 250000),
('P02', 'Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic', 'XL', 150000),
('P04', 'Áo hoodie', NULL, -200000),
('P05', 'Áo khoác', NULL, -100000),
('P06', 'Áo len', 'XL', 300000),
('P07', 'Áo khoác gió', NULL, 200000),
('P08', 'Quần đùi thun', NULL, 60000),
('P09', 'Áo phao giữ ấm', 'L', 300000),
('P10', 'Quần dài thun', NULL, 700000);


UPDATE products
SET Price = Price * 1.1;


DELETE FROM products
WHERE Size IS NULL OR Price < 0;


SELECT * FROM products;

SELECT ProductName, Size
FROM products;

SELECT *
FROM products
WHERE Price > 300000;
