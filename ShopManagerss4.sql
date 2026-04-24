CREATE DATABASE shopmanager;
use shopmanager;


CREATE TABLE Categories (
category_id INT AUTO_INCREMENT PRIMARY KEY,
category_name VARCHAR(100) NOT NULL UNIQUE

);


CREATE TABLE Products (
product_id INT PRIMARY KEY AUTO_INCREMENT,
product_name VARCHAR(100) UNIQUE NOT NULL,
price DECIMAL(10,2) NOT NULL,
stock INT CHECK(stock>=0) NOT NULL,
category_id INT,
CONSTRAINT FOREIGN KEY(category_id) REFERENCES Categories(category_id)

);

INSERT INTO Categories
VALUES (1,'Điện tử'),(2,'Thời trang');


INSERT INTO Products(product_name,price,stock,category_id)
VALUES ('iPhone 15',25000000,10,1),
('SamSung S23',20000000,5,1),
('Áo sơ mi nam',500000,50,2),
('Giày thể thao',1200000,20,2);


UPDATE Products
SET price=26000000 WHERE product_name='iPhone 15' ;


UPDATE Products 
SET stock = stock+10 WHERE category_id=1;

DELETE FROM Products
WHERE product_id = 4;
SET SQL_SAFE_UPDATES = 0;
DELETE FROM Products WHERE price < 1000000;

SELECT * FROM Products;

SELECT * FROM Products WHERE stock > 15;

SELECT * FROM Products WHERE price BETWEEN 1000000 AND 25000000;

SELECT * FROM Products WHERE stock > 0 AND  product_name <> 'iPhone 15' ;

SELECT * FROM Products WHERE category_id <> 1 AND price > 500000;