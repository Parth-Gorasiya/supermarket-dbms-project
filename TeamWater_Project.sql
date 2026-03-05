/*
* TEAM WATER
* Members: 
* 	Juhair Alam, 
* 	Tyler George, 
* 	Abrar Bari, 
*	Aiden Burchett, 
*	Daniel Agrawal, 
*	Parth Gorasiya
* MySQL: 8.0
* Run instructions: execute the sql file
*/

-- Setup environment
SET sql_mode = 'STRICT_TRANS_TABLES,ONLY_FULL_GROUP_BY';
SET FOREIGN_KEY_CHECKS = 0;

-- Create the database
DROP DATABASE IF EXISTS supermarket;
CREATE DATABASE IF NOT EXISTS supermarket;
USE supermarket;

-- Employees table
CREATE TABLE Employees (
    eid INT PRIMARY KEY AUTO_INCREMENT,
    fname VARCHAR(50) NOT NULL,
    lname VARCHAR(50) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) NOT NULL
);

-- Products table
CREATE TABLE Products (
    pid INT PRIMARY KEY AUTO_INCREMENT,
    pname VARCHAR(100) NOT NULL,
    quantity INT UNSIGNED NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

-- Customers table  (phone and email can be NULL)
CREATE TABLE Customers (
    cid INT PRIMARY KEY AUTO_INCREMENT,
    fname VARCHAR(50) NOT NULL,
    lname VARCHAR(50) NOT NULL,
    phone VARCHAR(20) NULL,
    email VARCHAR(100) NULL
);

-- Suppliers table
CREATE TABLE Suppliers (
    supid INT PRIMARY KEY AUTO_INCREMENT,
    supname VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL
);

-- Sales table (cid can be NULL)
CREATE TABLE Sales (
    sid INT PRIMARY KEY AUTO_INCREMENT,
    eid INT NOT NULL,
    cid INT NULL,
    date DATE NOT NULL,
    cost DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (eid) REFERENCES Employees(eid),
    FOREIGN KEY (cid) REFERENCES Customers(cid)
);

-- SalesItems table  (sid + pid composite key)
CREATE TABLE SalesItems (
    sid INT NOT NULL,
    pid INT NOT NULL,
    quantity INT UNSIGNED NOT NULL,
    PRIMARY KEY (sid, pid),
    FOREIGN KEY (sid) REFERENCES Sales(sid),
    FOREIGN KEY (pid) REFERENCES Products(pid)
);

-- Purchases table
CREATE TABLE Purchases (
    purid INT PRIMARY KEY AUTO_INCREMENT,
    eid INT NOT NULL,
    supid INT NOT NULL,
    date DATE NOT NULL,
    cost DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (eid) REFERENCES Employees(eid),
    FOREIGN KEY (supid) REFERENCES Suppliers(supid)
);

-- PurchasesItems table (purid + pid composite key)
CREATE TABLE PurchasesItems (
    purid INT NOT NULL,
    pid INT NOT NULL,
    quantity INT UNSIGNED NOT NULL,
    PRIMARY KEY (purid, pid),
    FOREIGN KEY (purid) REFERENCES Purchases(purid),
    FOREIGN KEY (pid) REFERENCES Products(pid)
);


-- Indexes
CREATE INDEX sales_date
	ON Sales (date DESC);
CREATE INDEX purchases_date
	ON Purchases (date DESC);
CREATE INDEX employees_name
	ON Employees (lname ASC, fname ASC);
CREATE INDEX customers_name
	ON Customers (lname ASC, fname ASC);
	
-- Views
CREATE VIEW DailyTotals
	AS SELECT date, SUM(cost) AS total_revenue
		FROM Sales
		GROUP BY date
		ORDER BY date;

-- Data Entry
-- Employees (6 total)
INSERT INTO Employees (fname, lname, position, salary) VALUES
('Juhair', 'Alam', 'Cashier', 32000),
('Daniel', 'Agrawal', 'Manager', 55000),
('Abrar', 'Bari', 'Stock Clerk', 30000),
('Aidan', 'Smith', 'Cashier', 33000),
('Tyler', 'King', 'Supervisor', 48000),
('Parth', 'Gourasiya', 'Stock Clerk', 29500);

-- Products (12 total)
INSERT INTO Products (pname, quantity, price) VALUES
('Rice Bag 5kg', 50, 12.99),
('Olive Oil 1L', 40, 8.49),
('Milk 1L', 100, 1.29),
('Eggs Dozen', 80, 2.99),
('Soap Bar', 150, 0.99),
('Shampoo 500ml', 60, 4.79),
('Pasta 1kg', 70, 3.49),
('Tomato Sauce Jar', 55, 2.19),
('Orange Juice 1L', 90, 2.79),
('Coffee 500g', 45, 6.99),
('Bananas 1kg', 120, 1.09),
('Chicken Breast 1kg', 65, 5.49);

-- Customers (8 total)
INSERT INTO Customers (fname, lname, phone, email) VALUES
('Alice', 'Brown', '555-1234', 'alice@example.com'),
('Mark', 'Wilson', NULL, 'markw@example.com'),
('Sarah', 'Patel', '555-6789', NULL),
('Tom', 'Cruz', NULL, NULL),
('Linda', 'Shaw', '555-8888', 'lshaw@gmail.com'),
('Jacob', 'Miles', '555-4444', NULL),
('Rebecca', 'Stone', NULL, 'rebecca_stone@mail.com'),
('Leo', 'Ortega', NULL, NULL);

-- Suppliers (6 total)
INSERT INTO Suppliers (supname, address) VALUES
('FreshFarm Foods', '123 Green St'),
('Daily Essentials Co', '55 Market Ave'),
('Global Traders Ltd', '900 Canyon Rd'),
('Sunrise Imports', '221 Harbor Blvd'),
('PureGoods Wholesale', '188 Valley Dr'),
('SuperSource Market', '77 Orchard Rd');

-- Sales (8 total)
INSERT INTO Sales (eid, cid, date, cost) VALUES
(1, 1, '2025-11-02', 20.56),
(2, NULL, '2025-11-03', 5.98),
(1, 3, '2025-11-04', 14.27),
(3, 4, '2025-11-05', 3.28),
(4, 5, '2025-11-06', 9.70),
(5, NULL, '2025-11-06', 15.49),
(6, 8, '2025-11-07', 7.19),
(2, 2, '2025-11-08', 18.32);

-- SalesItems 
INSERT INTO SalesItems (sid, pid, quantity) VALUES
(1, 1, 1),
(1, 3, 2),
(2, 5, 2),
(3, 4, 1),
(4, 5, 1),
(5, 7, 1),
(5, 9, 1),
(6, 2, 1),
(7, 11, 2),
(8, 10, 1);

-- Purchases( 6 total)
INSERT INTO Purchases (eid, supid, date, cost) VALUES
(2, 1, '2025-11-01', 200.00),
(3, 2, '2025-11-02', 350.00),
(1, 3, '2025-11-03', 120.00),
(5, 4, '2025-11-04', 220.00),
(6, 5, '2025-11-05', 180.00),
(4, 6, '2025-11-07', 260.00);

-- PurchasesItems 
INSERT INTO PurchasesItems (purid, pid, quantity) VALUES
(1, 1, 20),
(1, 3, 50),
(2, 5, 100),
(3, 2, 30),
(4, 7, 40),
(5, 11, 60),
(6, 10, 25),
(6, 12, 35);

-- Triggers
DELIMITER //
CREATE TRIGGER Increase_Inventory_After_Purchase
	AFTER INSERT ON PurchasesItems
    FOR EACH ROW
BEGIN
	UPDATE Products 
    SET quantity= quantity + NEW.quantity
    WHERE pid = NEW.pid;
END//

CREATE TRIGGER Decrease_Inventory_After_Sale
	AFTER INSERT ON SalesItems
    FOR EACH ROW
BEGIN
	UPDATE Products 
    SET quantity = quantity - NEW.quantity
    WHERE pid = NEW.pid;
END//
DELIMITER ;

-- Show total sales revenue for each day
SELECT date, SUM(cost) AS total_revenue
FROM Sales
GROUP BY date
ORDER BY date;
/* Result:
2025-11-02	20.56
2025-11-03	5.98
2025-11-04	14.27
2025-11-05	3.28
2025-11-06	25.19
2025-11-07	7.19
2025-11-08	18.32
*/

-- Products that are low on stock (quantity < 50)
SELECT pid, pname, quantity
FROM Products
WHERE quantity < 50;
/* Result:
2	Olive Oil 1L	40
10	Coffee 500g	45
*/

-- Total quantity sold for each product
SELECT p.pname, SUM(si.quantity) AS total_sold
FROM SalesItems si
JOIN Products p ON si.pid = p.pid
GROUP BY p.pid
ORDER BY total_sold DESC;
/* Result:
Soap Bar	3
Milk 1L	2
Bananas 1kg	2
Rice Bag 5kg	1
Eggs Dozen	1
Pasta 1kg	1
Orange Juice 1L	1
Olive Oil 1L	1
Coffee 500g	1
*/

-- List all purchases with supplier and employee info
SELECT pu.purid, pu.date, pu.cost,
       e.fname AS employee,
       s.supname AS supplier
FROM Purchases pu
JOIN Employees e ON pu.eid = e.eid
JOIN Suppliers s ON pu.supid = s.supid;
/* Result:
1	2025-11-01	200.00	Daniel	FreshFarm Foods
2	2025-11-02	350.00	Abrar	Daily Essentials Co
3	2025-11-03	120.00	Juhair	Global Traders Ltd
4	2025-11-04	220.00	Tyler	Sunrise Imports
5	2025-11-05	180.00	Parth	PureGoods Wholesale
6	2025-11-07	260.00	Aidan	SuperSource Market
*/

-- Employees and the number of sales they handled
SELECT e.fname, e.lname, COUNT(s.sid) AS sales_count
FROM Employees e
LEFT JOIN Sales s ON e.eid = s.eid
GROUP BY e.eid
ORDER BY sales_count DESC;
/* Result:
Juhair	Alam	2
Daniel	Agrawal	2
Abrar	Bari	1
Aidan	Smith	1
Tyler	King	1
Parth	Gourasiya	1
*/

-- Sales with no registered customer
SELECT sid, date, cost
FROM Sales
WHERE cid IS NULL;
/* Result:
2	2025-11-03	5.98
6	2025-11-06	15.49
*/

-- Total number of products purchased from suppliers
SELECT p.pname, SUM(pi.quantity) AS total_purchased
FROM PurchasesItems pi
JOIN Products p ON pi.pid = p.pid
GROUP BY p.pid
ORDER BY total_purchased DESC;
/* Result:
Soap Bar	100
Bananas 1kg	60
Milk 1L	50
Pasta 1kg	40
Chicken Breast 1kg	35
Olive Oil 1L	30
Coffee 500g	25
Rice Bag 5kg	20
*/

-- reset environment
SET FOREIGN_KEY_CHECKS = 1;