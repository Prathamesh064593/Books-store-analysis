CREATE TABLE Books(
Book_ID	SERIAL	PRIMARY KEY,
Title	VARCHAR(50),
Author	VARCHAR(50),	
Genre	VARCHAR(50),	
Published_Year	INT,	
Price	NUMERIC(10,2),	
Stock	INT
);

CREATE TABLE Customers(
Customer_ID	SERIAL	PRIMARY KEY,
Name VARCHAR(100),
Email VARCHAR(100),
Phone INT,	
City VARCHAR(100),	
Country	VARCHAR(100)	
);

CREATE TABLE Orders(
Order_ID SERIAL	PRIMARY KEY,
Customer_ID	INT REFERENCES Customers(Customer_ID),	
Book_ID	INT REFERENCES Books(Book_ID),	
Order_Date DATE,	
Quantity INT,
Total_Amount NUMERIC(10,2)	
);

SELECT * FROM books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- 1) Retrieve all books in the "Fiction" genre:
SELECT * FROM Books
WHERE genre = 'Fiction';

-- 2) Find books published after the year 1950:
SELECT * FROM Books
WHERE published_year > 1950;

-- 3) List all customers from the Canada:
SELECT * FROM Customers
WHERE country = 'Canada';


-- 4) Show orders placed in November 2023:
SELECT * FROM Orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';


-- 5) Retrieve the total stock of books available:
SELECT SUM(Stock) FROM Books;


-- 6) Find the details of the most expensive book:
SELECT * FROM Books
ORDER BY price DESC
LIMIT 1;

-- 7) Show all customers who ordered more than 1 quantity of a book:
SELECT * FROM Orders
WHERE quantity > 1;

-- 8) Retrieve all orders where the total amount exceeds $20:
SELECT * FROM Orders
WHERE total_amount > 20;

-- 9) List all genres available in the Books table:
SELECT DISTINCT genre
FROM Books;

-- 10) Find the book with the lowest stock:
SELECT * FROM Books
ORDER BY stock ASC
LIMIT 1;

-- 11) Calculate the total revenue generated from all orders:
SELECT SUM(total_amount)
FROM Orders;

-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:
SELECT b.genre, SUM(o.quantity)
FROM Orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY b.genre;


-- 2) Find the average price of books in the "Fantasy" genre:
SELECT AVG(price) FROM books AS avg_price_of_fantasy
WHERE genre = 'Fantasy';


-- 3) List customers who have placed at least 2 orders:
SELECT customer_id, COUNT(Order_id) AS ORDER_count
FROM Orders
GROUP BY customer_id
HAVING COUNT(Order_id)>=2;

-- 4) Find the most frequently ordered book:
SELECT b.title, b.book_id, b.genre, o.quantity
FROM orders o
JOIN books b ON o.book_id = b.book_id
ORDER BY quantity DESC
LIMIT 1;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
SELECT * FROM books
WHERE genre = 'Fantasy'
ORDER BY price DESC
LIMIT 3;



-- 6) Retrieve the total quantity of books sold by each author:
SELECT b.author, SUM(o.quantity) AS Total_quantity_sold
FROM Orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY b.author;

-- 7) List the cities where customers who spent over $30 are located:
SELECT DISTINCT c.city, o.Total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.total_amount > 30

SELECT * FROM orders
SELECT * FROM customers
SELECT * FROM books
-- 8) Find the customer who spent the most on orders:
SELECT c.name , SUM(o.total_amount) AS Total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.name
ORDER BY total_spent DESC;

--9) Calculate the stock remaining after fulfilling all orders:
SELECT b.book_id, b,title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,
	   b.stock- COALESCE(SUM(o.quantity),0) AS Remaining_quantity
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id;



