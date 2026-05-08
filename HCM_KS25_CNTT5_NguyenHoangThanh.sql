CREATE DATABASE BookStoreDB;

USE BookStoreDB;

DROP TABLE categorys;
DROP TABLE books;
DROP TABLE bookOrders;

CREATE TABLE IF NOT EXISTS categorys (
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS books  (
	book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    status INT DEFAULT 1, 
    publish_date DATE,
    price DECIMAL(10,2),
    category_id INT, 
    
    FOREIGN KEY (category_id) REFERENCES categorys(category_id)
);

CREATE TABLE IF NOT EXISTS bookOrders (
	order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    book_id INT,
    order_date DATE DEFAULT (CURRENT_DATE),
    delivery_date DATE,
    
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE
);

ALTER TABLE books  
ADD COLUMN author_name VARCHAR(100) NOT NULL;

ALTER TABLE bookOrders
MODIFY customer_name VARCHAR(200);

INSERT INTO categorys (category_id, category_name, description)
VALUE 	
	(1, 'IT & Tech', 'Sách lập trình'),
	(2, 'Business', 'Sách kinh doanh'),
	(3, 'Novel', 'Tiểu thuyết');
    
INSERT INTO books (book_id, title, status, publish_date, price, category_id, author_name)
VALUE 	
	(1, 'Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
    (2, 'Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
    (3, 'JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
    (4, 'Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');
	
INSERT INTO bookOrders (order_id, customer_name, book_id, order_date, delivery_date)
VALUE 	
	(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
    (102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
    (103, 'Le Hoang Yen', 4, '2025-03-12', NULL);
    
UPDATE books 
SET price = price + 50000
WHERE category_id = 1;

UPDATE bookOrders
SET delivery_date = '2025-12-31'
WHERE order_id AND delivery_date IS NULL;

DELETE FROM bookOrders
WHERE order_id AND order_date < '2025-02-01';

SELECT title, author_name,
CASE 
	WHEN status = 1 THEN 'Còn hàng'
	WHEN status = 0 THEN 'Hết hàng'
	END AS status_name 
FROM books;

SELECT b.title, b.price, c.category_name FROM categorys c
INNER JOIN books b 
ON c.category_id = b.category_id;

SELECT * FROM books
ORDER BY price DESC
LIMIT 2;

SELECT * FROM books 
WHERE book_id AND price > (SELECT AVG(price) FROM books);