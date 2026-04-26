DROP DATABASE BaiTapOnLuyen2;
CREATE DATABASE BaiTapOnLuyen2;
USE BaiTapOnLuyen2;

CREATE TABLE Categories (
    category_id VARCHAR(5) PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE Products (
    product_id VARCHAR(5) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    category_id VARCHAR(5),
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Customers (
    customer_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    address VARCHAR(255)
);

CREATE TABLE Orders (
    order_id VARCHAR(5) PRIMARY KEY,
    customer_id VARCHAR(5),
    order_date DATETIME,
    status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE OrderDetails (
    order_detail_id INT PRIMARY KEY,
    order_id VARCHAR(5),
    product_id VARCHAR(5),
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Categories VALUES
('C01', 'Nước giải khát'),
('C02', 'Đồ ăn');

INSERT INTO Products VALUES
('P01', 'Coca Cola', 10000, 50, 'C01'),
('P02', 'Pepsi', 12000, 30, 'C01'),
('P03', 'Trà sữa', 50000, 0, 'C01'),
('P04', 'Bánh mì', 15000, 20, 'C02');

INSERT INTO Customers VALUES
('KH01', 'Nguyễn Văn A', 'Hà Nội'),
('KH02', 'Trần Thị B', 'Hồ Chí Minh'),
('KH03', 'Lê Văn C', 'Hà Nội'),
('KH04', 'Phạm Văn D', 'Đà Nẵng');

INSERT INTO Orders VALUES
('O01', 'KH01', '2025-10-01', 'Completed'),
('O02', 'KH02', '2025-10-02', 'Pending'),
('O03', 'KH01', '2025-10-03', 'Completed');

INSERT INTO OrderDetails VALUES
(1, 'O01', 'P01', 2, 10000),
(2, 'O01', 'P02', 1, 12000),
(3, 'O02', 'P04', 3, 15000),
(4, 'O03', 'P01', 5, 10000);

-- 1. Lấy danh sách các sản phẩm thuộc danh mục 'Nước giải khát' có giá bán từ 10.000đ đến 50.000đ và vẫn còn hàng trong kho.
SELECT * FROM Products
WHERE category_id = 'C01'
AND price BETWEEN 10000 AND 50000
AND stock > 0;

-- 2. Tìm những khách hàng có họ là "Nguyễn" HOẶC địa chỉ ở "Hà Nội".
SELECT * FROM Customers
WHERE full_name LIKE 'Nguyễn%'
OR address LIKE '%Hà Nội%';

-- 3. In ra danh sách tổng quan Đơn hàng gồm: Mã Đơn, Ngày Mua, Trạng thái và Tên Khách Hàng. Sắp xếp kết quả theo ngày mua mới nhất lên đầu.
SELECT o.order_id, o.order_date, o.status, c.full_name
FROM Orders as o
JOIN Customers as c
ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC;

-- 4. Một khách hàng gọi lên tổng đài hỏi về chi tiết hóa đơn. Hãy in ra biên lai gồm: Tên khách hàng, Ngày mua, Tên sản phẩm, Số lượng mua, Đơn giá.
SELECT c.full_name, o.order_date, p.product_name, od.quantity, od.price
FROM OrderDetails as od
JOIN Orders as o
ON o.order_id = od.order_id
JOIN Customers as c
ON c.customer_id = o.customer_id
JOIN Products as p
ON p.product_id = od.product_id;

-- 5. Phòng Marketing cần danh sách những khách hàng chưa từng mua bất kỳ đơn hàng nào để gửi mã giảm giá kích cầu. Lấy ra thông tin của họ. 
SELECT * FROM Customers
WHERE customer_id NOT IN (
SELECT customer_id FROM Orders
);