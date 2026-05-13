
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'TechStoreDB')
BEGIN
    CREATE DATABASE TechStoreDB;
END
GO

USE TechStoreDB;
GO

IF OBJECT_ID('Users', 'U') IS NOT NULL DROP TABLE Users;
IF OBJECT_ID('OrderDetails', 'U') IS NOT NULL DROP TABLE OrderDetails;
IF OBJECT_ID('Orders', 'U') IS NOT NULL DROP TABLE Orders;
IF OBJECT_ID('Customers', 'U') IS NOT NULL DROP TABLE Customers;
IF OBJECT_ID('Products', 'U') IS NOT NULL DROP TABLE Products;
GO


CREATE TABLE Products (
    product_id   BIGINT PRIMARY KEY,
    product_name NVARCHAR(255) NOT NULL,
    description  NVARCHAR(MAX),
    product_type NVARCHAR(100),
    price        DECIMAL(18,2) NOT NULL,
    image_url    NVARCHAR(500)
);
GO

CREATE TABLE Users (
    user_id  BIGINT IDENTITY(1,1) PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email    VARCHAR(100),
    role     VARCHAR(20) DEFAULT 'USER'
);
GO

CREATE TABLE Customers (
    customer_id   BIGINT IDENTITY(1,1) PRIMARY KEY,
    customer_name NVARCHAR(255) NOT NULL,
    email         NVARCHAR(255),
    address       NVARCHAR(500),
    phone         NVARCHAR(50),
    note          NVARCHAR(500)
);
GO


CREATE TABLE Orders (
    order_id     BIGINT IDENTITY(1,1) PRIMARY KEY,
    customer_id  BIGINT NOT NULL,
    order_date   DATETIME DEFAULT GETDATE(),
    total_amount DECIMAL(18,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
GO


CREATE TABLE OrderDetails (
    detail_id  BIGINT IDENTITY(1,1) PRIMARY KEY,
    order_id   BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity   INT NOT NULL,
    unit_price DECIMAL(18,2) NOT NULL,
    line_total DECIMAL(18,2) NOT NULL,
    FOREIGN KEY (order_id)   REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
GO


INSERT INTO Products (product_id, product_name, description, product_type, price, image_url) VALUES
(1001, N'iPhone 15 Pro Max', N'Apple iPhone 15 Pro Max 256GB, chip A17 Pro, hệ thống camera 48MP, thiết kế Titanium, màn hình Super Retina XDR.', N'Điện thoại', 1199.99, N'https://images.unsplash.com/photo-1695048133142-1a20484d2569?auto=format&fit=crop&q=80&w=400'),
(1002, N'Samsung Galaxy S24 Ultra', N'Samsung Galaxy S24 Ultra 256GB, Snapdragon 8 Gen 3, camera 200MP, bút S Pen đi kèm, tính năng AI.', N'Điện thoại', 1099.99, N'https://images.unsplash.com/photo-1610945264803-c22b62d2a7b3?auto=format&fit=crop&q=80&w=400'),
(1003, N'MacBook Pro 14 inch', N'Apple MacBook Pro 14 inch chip M3 Pro, 18GB RAM, 512GB SSD, màn hình Liquid Retina XDR, pin lên tới 17 giờ.', N'Máy tính xách tay', 1999.99, N'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&q=80&w=400'),
(1004, N'Dell XPS 15', N'Dell XPS 15 với Intel Core i7-13700H, 16GB RAM, 512GB SSD, màn hình OLED 15.6 inch, NVIDIA RTX 4050.', N'Máy tính xách tay', 1499.99, N'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?auto=format&fit=crop&q=80&w=400'),
(1005, N'HP LaserJet Pro M404dn', N'Máy in HP LaserJet Pro M404dn đơn sắc, tốc độ 40 trang/phút, in hai mặt tự động, kết nối mạng, công suất 80.000 trang/tháng.', N'Máy in', 299.99, N'https://images.unsplash.com/photo-1612815154858-60aa4c59eaa6?auto=format&fit=crop&q=80&w=400'),
(1006, N'Canon PIXMA G3020', N'Máy in Canon PIXMA G3020 phun mực liên tục không dây, in/quét/sao chép, bình mực dung lượng cao, kết nối WiFi.', N'Máy in', 199.99, N'https://bizweb.dktcdn.net/100/433/921/products/may-in-phun-mau-canon-g3020-2-da-chuc-nang-8.jpg?v=1697009574227'),
(1007, N'iPad Air M2', N'Apple iPad Air 11 inch chip M2, 128GB, màn hình Liquid Retina, Touch ID, USB-C, hỗ trợ Apple Pencil Pro.', N'Máy tính bảng', 599.99, N'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?auto=format&fit=crop&q=80&w=400'),
(1008, N'Lenovo ThinkPad X1 Carbon', N'Lenovo ThinkPad X1 Carbon Gen 11, Intel Core i7-1365U, 16GB RAM, 512GB SSD, màn hình OLED 2.8K 14 inch.', N'Máy tính xách tay', 1699.99, N'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?auto=format&fit=crop&q=80&w=400');
GO

INSERT INTO Users (username, password, email, role) VALUES
('admin', 'admin123', 'admin@abcecommerce.com', 'ADMIN'),
('user', 'user123', 'user@abcecommerce.com', 'USER');
GO

SELECT N'Cơ sở dữ liệu đã được tạo thành công với ' + CAST(COUNT(*) AS VARCHAR) + N' sản phẩm.' AS Result FROM Products;
GO
