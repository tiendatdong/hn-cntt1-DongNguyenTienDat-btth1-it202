CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal','VIP') NOT NULL
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('completed','cancelled') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(10,2) NOT NULL CHECK (total_price >= 0),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);
INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A','0901111111','Ha Noi','Normal'),
('Tran Thi B','0902222222','Hai Phong','VIP'),
('Le Van C','0903333333','Hai Duong','Normal'),
('Pham Thi D','0904444444','Da Nang','VIP'),
('Hoang Van E','0905555555','Hue','Normal'),
('Do Thi F','0906666666','Quang Ninh','Normal'),
('Vu Van G','0907777777','Thai Binh','Normal');
INSERT INTO products (product_name, category, price, stock) VALUES
('Gao ST25','Thuc pham','20000',50),
('Mi Hao Hao','Thuc pham','3500',100),
('Nuoc Coca','Do uong','10000',0), -- stock = 0
('Nuoc Pepsi','Do uong','9500',30),
('Sua Vinamilk','Do uong','12000',40),
('Ban chai P/S','Gia dung','15000',20),
('Kem danh rang P/S','Gia dung','18000',25),
('Nuoc mam Nam Ngu','Thuc pham','25000',15),
('Banh Oreo','Thuc pham','12000',60),
('Nuoc Aquafina','Do uong','7000',80);
INSERT INTO orders (customer_id, order_date, status) VALUES
(1,'2026-04-01','completed'),
(2,'2026-04-02','completed'),
(3,'2026-04-03','cancelled'),
(4,'2026-04-04','completed'),
(5,'2026-04-05','completed');
INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1,1,2,40000),
(1,2,5,17500),
(2,4,3,28500),
(2,5,2,24000),
(2,6,1,15000),
(3,7,2,36000),
(3,8,1,25000),
(4,9,3,36000),
(4,10,2,14000),
(5,2,10,35000),
(5,5,5,60000),
(5,1,1,20000);
UPDATE products
SET stock = stock - 5
WHERE id = 1 AND stock >= 5;
