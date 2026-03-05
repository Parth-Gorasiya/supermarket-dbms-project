SET sql_mode = 'STRICT_TRANS_TABLES,ONLY_FULL_GROUP_BY';
SET FOREIGN_KEY_CHECKS = 0;

CREATE SCHEMA `supermarket`;

USE `supermarket`;

CREATE TABLE `Employees` (
	`eid` INT UNSIGNED NOT NULL,
    `fname` VARCHAR(40) NOT NULL,
    `lname` VARCHAR(40) NOT NULL,
    `position` VARCHAR(40) NOT NULL,
    `salary` DECIMAL(9,2) NOT NULL,
    CONSTRAINT employees_pk PRIMARY KEY (`eid`)
	);

CREATE TABLE Products (
	`pid` INT UNSIGNED NOT NULL,
    `pname`	VARCHAR(40) NOT NULL,
    `quantity` INT UNSIGNED NOT NULL,
    `price` DECIMAL(9,2) NOT NULL,
    CONSTRAINT products_pk PRIMARY KEY (`pid`)
	);

CREATE TABLE Customers (
	cid INT UNSIGNED NOT NULL,
    fname VARCHAR(40) NOT NULL,
    lname VARCHAR(40) NOT NULL,
    phone VARCHAR(10) NULL,
    email VARCHAR(60) NULL,
    CONSTRAINT customer_pk PRIMARY KEY (cid)
	);

CREATE TABLE Sales (
	sid INT UNSIGNED NOT NULL,
    eid INT UNSIGNED NOT NULL,
    cid INT UNSIGNED NULL,
    `date` DATETIME NOT NULL,
    cost DECIMAL(9,2) NOT NULL,
    CONSTRAINT sales_pk PRIMARY KEY (sid),
    CONSTRAINT sales_employees_fk FOREIGN KEY (eid) REFERENCES Employees (eid),
    CONSTRAINT sales_customers_fk FOREIGN KEY (cid) REFERENCES Customers (cid)
	);
    
CREATE TABLE SalesItems (
	sid INT UNSIGNED NOT NULL,
    pid INT UNSIGNED NOT NULL,
    quantity INT UNSIGNED NOT NULL,
    CONSTRAINT sales_items_pk PRIMARY KEY (sid, pid),
    CONSTRAINT sales_items_sales_fk FOREIGN KEY (sid) REFERENCES Sales (sid),
    CONSTRAINT sales_items_products_fk FOREIGN KEY (pid) REFERENCES Products (pid)
	);

CREATE TABLE Suppliers (
	supid INT UNSIGNED NOT NULL,
    supname VARCHAR(40) NOT NULL,
    address VARCHAR(100) NOT NULL,
    CONSTRAINT suppliers_pk PRIMARY KEY (supid)
	);
    
CREATE TABLE Purchases (
	purid INT UNSIGNED NOT NULL,
    eid INT UNSIGNED NOT NULL,
    supid INT UNSIGNED NOT NULL,
    `date` DATETIME NOT NULL,
    cost DECIMAL(9,2) NOT NULL,
    CONSTRAINT purchases_pk PRIMARY KEY (purid),
    CONSTRAINT purchases_employees_fk FOREIGN KEY (eid) REFERENCES Employees (eid),
    CONSTRAINT purchases_suppliers_fk FOREIGN KEY (supid) REFERENCES Suppliers (supid)
    );
    
CREATE TABLE PurchaseItems (
	purid INT UNSIGNED NOT NULL,
    pid INT UNSIGNED NOT NULL,
    quantity INT UNSIGNED NOT NULL,
    CONSTRAINT purchase_items_pk PRIMARY KEY (purid, pid),
    CONSTRAINT purchase_items_purchases_fk FOREIGN KEY (purid) REFERENCES Purchases (purid),
    CONSTRAINT purchase_items_products_fk FOREIGN KEY (pid) REFERENCES Products (pid)
    );
    
    
    
