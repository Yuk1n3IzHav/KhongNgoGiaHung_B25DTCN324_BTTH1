CREATE DATABASE IF NOT EXISTS minimart_db;
USE minimart_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('completed', 'cancelled') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(10,2) NOT NULL CHECK (total_price >= 0),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '090000001', 'Ha Noi', 'VIP'),
('Tran Thi B', '090000002', 'Hai Phong', 'Normal'),
('Le Van C', '090000003', 'Da Nang', 'VIP'),
('Pham Thi D', '090000004', 'HCM', 'Normal'),
('Hoang Van E', '090000005', 'Hue', 'Normal'),
('Do Thi F', '090000006', 'Can Tho', 'Normal'),
('Vu Van G', '090000007', 'Quang Ninh', 'Normal');

INSERT INTO products (product_name, category, price, stock) VALUES
('Milk', 'Food', 1.50, 100),
('Bread', 'Food', 1.00, 50),
('Apple', 'Food', 2.00, 80),
('Shampoo', 'Personal Care', 5.00, 30),
('Soap', 'Personal Care', 2.50, 0), -- hết hàng
('Toothpaste', 'Personal Care', 3.00, 40),
('Notebook', 'Stationery', 2.00, 60),
('Pen', 'Stationery', 1.20, 100),
('Pencil', 'Stationery', 0.80, 90),
('Eraser', 'Stationery', 0.50, 70);

INSERT INTO orders (customer_id, status) VALUES
(1, 'completed'),
(2, 'completed'),
(3, 'cancelled'),
(4, 'completed'),
(5, 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 3.00),
(1, 2, 3, 3.00),

(2, 3, 1, 2.00),
(2, 4, 2, 10.00),
(2, 6, 1, 3.00),

(3, 1, 1, 1.50),
(3, 5, 2, 5.00),

(4, 7, 2, 4.00),
(4, 8, 5, 6.00),

(5, 9, 3, 2.40),
(5, 10, 4, 2.00),
(5, 1, 1, 1.50);

UPDATE products
SET stock = stock - 5
WHERE product_id = 1 AND stock >= 5;