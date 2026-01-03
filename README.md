📚 Bookstore Sales Analysis (SQL Project)
📌 Overview

This project is a SQL-based Bookstore Sales Analysis system built using PostgreSQL.
It demonstrates practical database design, data integrity, and business-focused SQL analysis.

The project simulates a real-world bookstore scenario involving:

Books and inventory management

Customer information

Order processing and revenue analysis

It is designed for portfolio presentation, interviews, and real-world SQL practice.

🛠 Tech Stack

Database: PostgreSQL

Language: SQL

Tools: pgAdmin / psql

🧩 Database Schema
Tables

books – Stores book details and stock

customers – Stores customer information

orders – Stores order transactions

Relationships

One customer → many orders

One book → many orders

🗄️ Table Structure
books
Column	Type	Description
book_id	SERIAL (PK)	Unique book ID
title	VARCHAR	Book title
author	VARCHAR	Author name
genre	VARCHAR	Book genre
published_year	INT	Year published
price	NUMERIC(10,2)	Book price
stock	INT	Available stock
customers
Column	Type	Description
customer_id	SERIAL (PK)	Unique customer ID
name	VARCHAR	Customer name
email	VARCHAR	Email (unique)
phone	VARCHAR	Phone number
city	VARCHAR	City
country	VARCHAR	Country
orders
Column	Type	Description
order_id	SERIAL (PK)	Order ID
customer_id	INT (FK)	References customers
book_id	INT (FK)	References books
order_date	DATE	Order date
quantity	INT	Books ordered
total_amount	NUMERIC(10,2)	Order value
📥 Features Implemented

Relational database design with foreign keys

Data validation using constraints

Inventory tracking

Customer spending analysis

Revenue and sales analytics

Performance optimization using indexes

📊 Key SQL Queries Included
Basic Analysis

Retrieve books by genre

Find books published after a given year

List customers by country

Monthly order filtering

Total stock calculation

Advanced Analysis

Total books sold by genre

Average book price per genre

Customers with multiple orders

Most frequently ordered book

Highest spending customer

Remaining stock after sales

🚀 Sample Advanced Query
SELECT 
    b.title,
    SUM(o.quantity) AS total_sold
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.title
ORDER BY total_sold DESC;

📈 Performance Optimization

Indexes added for faster query execution:

CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_book ON orders(book_id);
CREATE INDEX idx_books_genre ON books(genre);

🎯 Learning Outcomes

Strong understanding of SQL joins and aggregations

Real-world business problem solving using SQL

PostgreSQL best practices

Data modeling and normalization

Query performance optimization

📎 How to Use This Project

Clone the repository

Run the SQL script in PostgreSQL

Execute analysis queries

Modify and extend for practice

📌 Future Enhancements

Monthly sales trend analysis

Stored procedures

Views for reporting

Python integration (Pandas + SQLAlchemy)

Power BI / Tableau dashboard

👤 Author

Aman Sharma
BCA Graduate | SQL & Python Enthusiast
📧 Email: amuush419@gmail.com

⭐ If you like this project

Give it a ⭐ on GitHub — it helps visibility and motivation.
