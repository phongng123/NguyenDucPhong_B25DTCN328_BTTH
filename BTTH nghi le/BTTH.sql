DROP DATABASE SupermarketDB;
CREATE DATABASE SupermarketDB;
USE supermarketDB;

CREATE TABLE Categories (
	categoryId int primary key,
    categoryName varchar(100)
);

CREATE TABLE Products (
	productId int primary key,
    productName varchar(100),
    categoryId int,
    price decimal(10,2),
    foreign key (categoryId) references Categories (categoryId)
);

CREATE TABLE Customers (
	customerId int primary key,
    customerName varchar(100)
);

CREATE TABLE Orders (
	orderId int primary key,
    customerId int,
    `status` varchar(100),
    totalAmount decimal(10,2),
    foreign key (customerId) references Customers (customerId)
);

CREATE TABLE OrderDetails (
	orderDetailId int primary key,
    orderId int,
    productId int,
    quantity int,
    price decimal(10,2),
    foreign key (orderId) references Orders (orderId),
    foreign key (productId) references Products (productId)
);

INSERT INTO Categories VALUES 
(1, 'Đo uong'), 
(2, 'Banh keo');

INSERT INTO Products VALUES
(1, 'Coca Cola', 1, 10000),
(2, 'Pepsi', 1, 9000),
(3, 'Banh Oreo', 2, 15000),
(4, 'KitKat', 2, 20000);

INSERT INTO Customers VALUES 
(1, 'Nguyen Van A'),
(2, 'Tran Thi B');

INSERT INTO Orders VALUES 
(1, 1, 'completed', 300000),
(2, 1, 'pending', 100000),
(3, 2, 'completed', 600000);

INSERT INTO OrderDetails VALUES 
(1, 1, 1, 10, 10000),
(2, 1, 3, 10, 15000),
(3, 3, 4, 30, 20000);

SELECT ROUND(SUM(totalAmount),2) AS totalRevenue
FROM Orders
WHERE `status` = 'completed';

SELECT 
	c.categoryName AS CategoryName,
    COUNT(p.productId) AS ProductCount,
    ROUND(AVG(p.price), 2) AS AveragePrice
FROM Products p
JOIN Categories c ON p.categoryId = c.categoryId
GROUP BY c.CategoryName;

SELECT
	c.customerName AS CustomerName,
    SUM(o.totalAmount) AS TotalSpent
FROM Orders o
JOIN Customers c ON o.customerId = c.customerId
WHERE o.`status` = 'completed'
GROUP BY c.customerName
HAVING SUM(o.totalAmount) > 500000;

SELECT 
	c.categoryName AS categoryName,
    COUNT(p.productId) AS ProductId,
    ROUND(AVG(p.price),2) AS AveragePrice
FROM Products p
JOIN Categories c ON p.categoryID = c.categoryID
GROUP BY c.categoryName;
