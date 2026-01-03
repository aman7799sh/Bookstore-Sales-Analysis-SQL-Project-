
--creating tables--


DROP TABLE IF EXISTS books;
CREATE TABLE books(
		Book_ID  SERIAL PRIMARY KEY,
		Title VARCHAR(100),
		Author VARCHAR(100),
		Genre VARCHAR(100),
		Published_Year INT,
		Price FLOAT,
		Stock INT
		);

DROP TABLE IF EXISTS customers;
CREATE TABLE customers(
		Customer_ID SERIAL PRIMARY KEY,
		Name VARCHAR (100),
		Email VARCHAR(100),
		Phone INT,
		City VARCHAR(100),
		Country VARCHAR(100)
		);


DROP TABLE IF EXISTS orders;
CREATE TABLE orders(
		Order_ID SERIAL PRIMARY KEY,
		Customer_ID INT REFERENCES customers(Customer_ID),
		Book_ID INT REFERENCES books(Book_ID) ,
		Order_Date DATE,
		Quantity INT,
		Total_Amount FLOAT
		)
SELECT * FROM orders;
SELECT * FROM customers;
SELECT * FROM books;


-- 1)retrieve all books from "fiction" gener.

SELECT * FROM books
WHERE genre = 'Fiction';


-- 2)find books publised after the year 1950 .

SELECT * FROM books
WHERE published_year >'1950';

-- 3) list all the customer from canada .

SELECT * FROM customers
WHERE country = 'Canada';


-- 4) Show orders placed in nov 2023.

SELECT * FROM orders
WHERE order_date BETWEEN '2023-11-1' AND '2023-11-30';

-- 5)retrive all total stocks ok books availabel .

SELECT SUM(stock) as total_stock
FROM books;

-- 6)find the details of most expensive book .

SELECT * FROM books 
ORDER BY price DESC
LIMIT 1 ;

-- 7) show all customer who order more then 1 quantity book .

SELECT * FROM orders
WHERE quantity >1;


-- 8)retriver all orders where the total amount exceeds 20$ .

SELECT * FROM orders
WHERE total_amount>20 ;

-- 9) list all the genres availabel in the books table .

SELECT DISTINCT genre
FROM books ;

--10) find the book with a lowest stock .

SELECT * FROM books
ORDER BY stock ASC
LIMIT 1 ;

-- 11) calculate the total revenue genrated form all orderes .
SELECT ROUND(SUM(total_amount)::NUMERIC, 2) AS Revenue
FROM orders ;

-- Advance quary--

-- 1) retrive the total numbers of books sold of each gener .

SELECT * FROM orders

SELECT b.genre , SUM(o.quantity) AS total_book_sold
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.genre ;


-- 2)Find the avrage price of books in "Fantasy" genre .

SELECT ROUND(AVG (price):: NUMERIC, 2) AS avg_price
FROM books
WHERE genre ='Fantasy';

-- 3)List customers who have placed at least 2 orders .


SELECT o.customer_id , c.name,
COUNT(o.order_id) AS Order_count
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY o.customer_id ,c.name
HAVING COUNT(order_id)>=2;


-- 4)find the most frequently ordered book .

SELECT o.book_id ,b.title,
COUNT(o.order_id) AS orders_count
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY o.book_id ,b.title
ORDER BY orders_count DESC
LIMIT 1;


-- 5)show the to 3 most expensive books of 'fantasy' genre .

SELECT * FROM books
WHERE genre = 'Fantasy'
ORDER BY price DESC
LIMIT 3 ;

-- 6)  retrive the total quantity of books sold by each athor .

SELECT b.author ,SUM(o.quantity) AS total_book_sold
FROM  orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY b.author ;


-- 7)list the cities where customers who spent over 30$ are located .

SELECT DISTINCT c.city ,total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE total_amount >30 ;

-- 8)find the customer who spent the most on orders .

SELECT c.customer_id, c.name, SUM(total_amount) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id , c.name
ORDER BY total_spent DESC 
LIMIT 1 ;

-- 9) calculate the stock remaining after fulfilling all orders .

SELECT b.book_id ,b.title ,b.stock, COALESCE(SUM(o.quantity),0)AS order_quantity,
		b.stock-COALESCE(SUM(o.quantity),0) AS remaining_quantity
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id 
ORDER BY b.book_id;















