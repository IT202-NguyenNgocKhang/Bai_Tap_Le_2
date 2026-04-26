CREATE DATABASE BOOK_WORM;
USE BOOK_WORM;

CREATE TABLE authors (
	id INT PRIMARY KEY AUTO_INCREMENT, 
    full_name VARCHAR(100) NOT NULL, 
    birth_year INT NOT NULL, 
    nationality VARCHAR(50) DEFAULT 'VIET NAM'
);

CREATE TABLE books (
	 id INT PRIMARY KEY AUTO_INCREMENT, 
     book_name VARCHAR(100) NOT NULL, 
     category VARCHAR(50) NOT NULL, 
     author_id INT NOT NULL, 
     price DECIMAL(18,2) CHECK(price >= 0) DEFAULT 0, 
     publish_year INT,
     CONSTRAINT FK_book_author FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE customers (
	id INT PRIMARY KEY AUTO_INCREMENT, 
    full_name VARCHAR(100) NOT NULL, 
    email VARCHAR(100) NOT NULL UNIQUE, 
    phone VARCHAR(20) NOT NULL UNIQUE, 
    registration_date DATE DEFAULT (CURRENT_DATE)
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Arthur Conan Doyle', 1859, 'Anh'),
('Dale Carnegie', 1888, 'Mỹ');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mắt Biếc', 'Văn học', 1, 110000, 1990),
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 1, 85000, 2008),
('Sherlock Holmes: Chiếc nhẫn tình cờ', 'Trinh thám', 2, 125000, 1887),
('Sherlock Holmes: Dấu bộ tứ', 'Trinh thám', 2, 130000, 1890),
('Đắc Nhân Tâm', 'Kỹ năng', 3, 95000, 1936),
('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 3, 89000, 1948),
('Kính Vạn Hoa', 'Thiếu nhi', 1, 45000, 1995),
('Thung lũng khủng khiếp', 'Trinh thám', 2, 115000, 1915);

INSERT INTO customers (full_name, email, phone) VALUES
('Nguyễn Văn A', 'vana@gmail.com', '0901234567'),
('Trần Thị B', 'thib@gmail.com', '0912345678'),
('Lê Văn C', 'vanc@gmail.com', '0923456789'),
('Phạm Minh D', 'minhd@gmail.com', '0934567890'),
('Hoàng Anh E', 'anhe@gmail.com', '0945678901');

-- Giả sử thêm khách hành mới nhưng trùng Email
INSERT INTO customers (full_name, email, phone) 
VALUES ('Lý Tiểu Long', 'vana@gmail.com', '0888888888');

/* GIẢI THÍCH: 
- Khi chạy lệnh này, hệ thống sẽ báo lỗi: "Duplicate entry 'vana@gmail.com' for key 'email'".
- Nguyên nhân: Do lúc tạo bảng ta đã đặt ràng buộc UNIQUE cho cột email. 
- Kết quả: Dòng dữ liệu này không được thêm vào bảng, giúp bảo vệ dữ liệu không bị loạn.
*/  