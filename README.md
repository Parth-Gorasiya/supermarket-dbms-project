# Supermarket Database Management System

This is a group project I worked on for my Database Management Systems (DBMS) class. The goal was to design and implement a relational database for a supermarket from scratch — starting from identifying the requirements all the way to writing the actual SQL code, triggers, and queries.

## About the Project

The idea behind this project was to simulate how a real supermarket would manage its day-to-day operations using a database. We had to think about what kind of data a supermarket needs to store and how all that data relates to each other. This includes things like keeping track of employees, customers, the products on the shelves, which suppliers provide those products, and all the sales and purchase transactions that happen every day.

We designed the whole system using MySQL 8.0 and made sure the schema follows Third Normal Form (3NF) to avoid data redundancy and keep things clean and efficient.

## What the Database Covers

Here is a breakdown of the main tables we created and what they represent:

- **Employees** — stores info about every employee working at the supermarket, like their name, position, salary, and hire date
- **Customers** — keeps track of customers who shop at the store, including optional contact info like phone and email
- **Products** — contains all the products available in the store, their price, and how many are currently in stock
- **Suppliers** — stores information about the companies that supply products to the supermarket
- **Sales** — records every sale transaction, including which employee processed it and which customer made the purchase
- **SalesItems** — a junction table that links each sale to the specific products that were bought and how many
- **Purchases** — records when the supermarket buys (restocks) products from a supplier
- **PurchasesItems** — another junction table that tracks which products were included in each supplier purchase and the quantities

## Features

### 3NF Schema Design
All tables are normalized to Third Normal Form. We removed all partial and transitive dependencies, which means there is no unnecessary repetition of data across the tables.

### Triggers
We wrote two automatic triggers:
- When a new sale item is inserted, the trigger automatically **decreases** the product's stock quantity
- When a new purchase item is inserted, the trigger automatically **increases** the product's stock quantity

This way, the inventory always stays up to date without having to manually update it every time.

### Indexes
We added indexes to speed up common queries:
- Index on the `sale_date` column in the Sales table
- Index on the `purchase_date` column in the Purchases table
- Composite index on `lname, fname` for both Employees and Customers (useful for name searches)

### Example Analytical Queries
We included several example queries that answer real business questions:
- Total revenue grouped by date
- Products that are running low on stock
- How many units of each product have been sold
- Total quantities purchased per product from suppliers
- Full purchase history with supplier and employee info
- Number of sales processed by each employee

## How to Run It

1. Make sure you have **MySQL 8.0** installed
2. Open MySQL Workbench or any MySQL client
3. Run `supermarket-schema.sql` first to create all the tables
4. Then run `TeamWater_Project.sql` to load the sample data and try out the example queries

## Technologies Used

- MySQL 8.0
- SQL (DDL, DML, triggers, indexes)

## Team

This project was built as a team assignment for our DBMS course. Our team name is **Team Water**.

## Notes

This was a really good learning experience. Designing the ER diagram first and then translating it into actual SQL tables helped me understand how relational databases work in practice. Writing the triggers was probably the most interesting part because it showed how the database can automate logic on its own without needing extra code from an application.
