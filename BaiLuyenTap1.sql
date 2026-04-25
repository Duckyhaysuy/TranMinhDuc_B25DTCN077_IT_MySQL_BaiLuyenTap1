CREATE DATABASE Mini_Mart;
USE Mini_Mart;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal','VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) CHECK (price >= 0),
    stock INT CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status ENUM('completed','cancelled'),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A','0901','HN','VIP'),
('Tran Thi B','0902','HN','Normal'),
('Le Van C','0903','HCM','VIP'),
('Pham Thi D','0904','DN','Normal'),
('Hoang Van E','0905','HN','Normal'),
('Do Thi F','0906','HCM','Normal'), 
('Bui Van G','0907','DN','Normal'); 

INSERT INTO products (product_name, category, price, stock) VALUES
('Sua tuoi','Food',20000,50),
('Banh mi','Food',10000,30),
('Nuoc ngot','Drink',15000,100),
('Cafe','Drink',30000,20),
('Tra sua','Drink',40000,10),
('Mi goi','Food',5000,200),
('Xa bong','Household',25000,40),
('Nuoc rua chen','Household',35000,0),
('Kem danh rang','Household',20000,60),
('Snack','Food',12000,80);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1,'2026-04-01','completed'),
(2,'2026-04-02','completed'),
(3,'2026-04-03','cancelled'),
(4,'2026-04-04','completed'),
(5,'2026-04-05','completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1,1,2,40000),
(1,2,1,10000),
(2,3,2,30000),
(2,4,1,30000),
(2,5,1,40000),
(3,1,1,20000),
(3,6,2,10000),
(4,7,1,25000),
(4,9,2,40000),
(5,1,3,60000),
(5,3,1,15000),
(5,10,2,24000);

SELECT * FROM customers
WHERE id NOT IN (SELECT DISTINCT customer_id FROM orders);

SELECT * FROM products
WHERE stock = 0;

SELECT * FROM orders
WHERE status = 'cancelled';

UPDATE products
SET stock = stock - 5
WHERE id = 1 AND stock >= 5;
