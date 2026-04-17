CREATE DATABASE MiniTest04;
USE MiniTest04;

CREATE TABLE Categories (
	category_id INT NOT NULL AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (category_id)
);

CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2),
    stock INT,
    category_id INT NOT NULL,
    FOREIGN KEY (category_id)
    REFERENCES Categories(category_id)
);

INSERT INTO  Categories (category_id,category_name)
VALUES (1, 'Điện tử'),
	   (2, 'Thời trang');
INSERT INTO Products (product_name ,price,stock,category_id)
VALUES ('iPhone 15',25000000,10, 1),
	   ('SamsungS23',20000000,5,1),
       ('Áo sơ mi nam',500000,50,2),
       ('Giày thể thao', 1200000, 20, 2);

UPDATE Products
SET price = 26000000
WHERE product_name = 'iPhone 15';

UPDATE Products
SET stock = stock + 10
WHERE category_id = 1;

DELETE FROM Products
WHERE product_id = 4;

DELETE FROM Products
WHERE price < 1000000;

SELECT p.product_id,p.product_name,p.price,stock
FROM Products p;

SELECT p.product_id,p.product_name,p.price,stock
FROM Products p
WHERE stock > 15;

