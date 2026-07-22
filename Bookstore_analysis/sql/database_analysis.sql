


DROP TABLE IF EXISTS books;
CREATE TABLE books(
Book_ID INT PRIMARY KEY,
Title VARCHAR(100),
Author VARCHAR(100),
Genre VARCHAR(50),
Published_Year INT,
Price NUMERIC(10,2),
Stock INT
);


DROP TABLE IF EXISTS customers;
CREATE TABLE customers(
Customer_ID INT PRIMARY KEY,
Name VARCHAR(100),
Email VARCHAR(100),
Phone VARCHAR(15),
City VARCHAR(100),
Country VARCHAR(150)
);


DROP TABLE IF EXISTS orders;
CREATE TABLE orders(
Order_ID INT PRIMARY KEY,
Customer_ID INT REFERENCES customers(Customer_ID),
Book_ID INT REFERENCES books(Book_ID),
Order_Date DATE,
Quantity INT,
Total_Amount NUMERIC(10,2)
);


SELECT * FROM books;
SELECT * FROM customers;
SELECT * FROM orders;














-- Retrieve all books in the "Fiction" genre

SELECT * FROM books
WHERE Genre='Fiction';


-- Find books published after the year 1950

SELECT * FROM books
WHERE Published_Year > 1950;


-- List all customers from the Canada

SELECT * FROM customers
WHERE Country='Canada';


-- Show orders placed in November 2023

SELECT * FROM orders 
WHERE Order_Date BETWEEN '2023-11-01' AND '2023-11-30' ;


-- Retrieve the total stock of books available

SELECT SUM(Stock) AS Total_Stock FROM books;


-- Find the details of the most expensive book

SELECT * FROM books
ORDER BY Price DESC
LIMIT 1;

SELECT *,
		ROW_NUMBER() OVER(ORDER BY Price DESC) AS ranking
		FROM books
		LIMIT 1;


-- Show all customers who ordered more than 1 quantity of a book

SELECT * FROM orders 
WHERE quantity >1;


SELECT c.Customer_ID,c.Name,o.Quantity FROM customers c
INNER JOIN 
orders o
ON o.Customer_ID = c.Customer_ID AND o.Quantity > 1;


-- Retrieve all orders where the total amount exceeds $20

SELECT * FROM orders
WHERE Total_Amount > 20;


-- List all genres available in the Books table

SELECT DISTINCT Genre FROM books;


-- Find the book with the lowest stock

SELECT b.*
FROM books b
WHERE b.Stock IN (
		SELECT MIN(b.Stock) AS Least_Stock FROM books b
)
GROUP BY b.Book_ID;


-- Calculate the total revenue generated from all orders

SELECT SUM(Total_Amount) AS Total_Revenue FROM orders;




--Advance Queries


-- Retrieve the total number of books sold for each genre

SELECT DISTINCT b.Genre , SUM(o.Quantity) AS Books_Sold 
FROM books b
INNER JOIN
orders o
ON b.Book_ID=o.Book_ID
GROUP BY b.Genre;


-- Find the average price of books in the "Fantasy" genre

SELECT Genre,AVG(price) AS Average_Price FROM books
WHERE Genre='Fantasy'
GROUP BY Genre;


-- List customers who have placed at least 2 orders

SELECT c.Customer_ID,c.Name,c.Email,c.Phone,c.City ,c.Country,COUNT(o.Customer_ID) AS Order_placed 
FROM customers c
INNER JOIN 
orders o
ON c.Customer_ID = o.Customer_ID 
GROUP BY c.Customer_ID
HAVING COUNT(o.Customer_ID) >1;


-- Find the most frequently ordered book

SELECT b.Book_ID,b.Title,b.Genre,b.Published_Year,b.Price,COUNT(o.Book_ID) AS Number_of_orders
FROM books b
INNER JOIN 
orders o
ON b.Book_ID=o.Book_ID
GROUP BY b.Book_ID
HAVING COUNT(o.Book_ID) IN
						(SELECT DISTINCT COUNT(o.Book_ID) FROM orders o
					GROUP BY o.Book_ID
					ORDER BY COUNT(o.Book_ID) DESC
					LIMIT 1
					);


-- Show the top 3 most expensive books of 'Fantasy' Genre 

SELECT * FROM books
WHERE Genre='Fantasy'
ORDER BY Price DESC
LIMIT 3;


-- Retrieve the total quantity of books sold by each author

SELECT b.Author,SUM(o.Quantity) AS Quantity_Sold 
FROM books b
INNER JOIN 
orders o
ON b.Book_ID=o.Book_ID
GROUP BY b.author;


-- List the cities where customers who spent over $30 are located

SELECT c.Name,c.City,o.total_amount AS Amount_Spent
FROM customers c
INNER JOIN 
orders o
ON c.Customer_ID=o.Customer_ID
WHERE o.Total_Amount > 30
GROUP BY c.Name,c.City,o.Total_amount;


-- Find the customer who spent the most on orders

SELECT o.Customer_ID ,c.Name,COUNT(o.Customer_ID) AS Order_placed ,SUM(o.Total_Amount) AS Amount_Spent
FROM customers c
INNER JOIN 
orders o
ON o.Customer_ID=c.Customer_ID
GROUP BY o.Customer_ID,c.Name
ORDER BY Amount_Spent DESC
LIMIT 1;


-- Calculate the stock remaining after fulfilling all orders

SELECT b.Book_ID,b.TItle,b.Stock,COALESCE(SUM(o.quantity),0) AS Quantity_Sold,
		((b.Stock)-COALESCE(SUM(o.Quantity),0)) AS Remaining_Stock
FROM books b
LEFT JOIN
orders o
ON b.Book_ID=o.Book_ID
GROUP BY b.Book_ID
ORDER BY b.Book_ID;