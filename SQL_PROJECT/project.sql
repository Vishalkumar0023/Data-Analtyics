CREATE TABLE Books (
	Book_ID SERIAL PRIMARY KEY,
	Title VARCHAR(100),
	Author VARCHAR(100),
	Genre VARCHAR(50),
	Published_Year INT,
	Price NUMERIC(10,2),
	Stock INT
);

CREATE TABLE Customers (
	Customer_ID SERIAL PRIMARY KEY,
	Name VARCHAR(100),
	Email VARCHAR(100),
	Phone VARCHAR(15),
	City VARCHAR(50),
	Country VARCHAR(150)
);

CREATE TABLE Orders (
	Order_ID SERIAL PRIMARY KEY,
	Customer_ID INT REFERENCES Customers(Customer_ID),
	Book_id INT REFERENCES Books(Book_ID),
	Order_Date DATE,
	Quantity INT ,
	Total_Amount NUMERIC(10,2)
);	

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


COPY Books(Book_ID,Title,Author,Genre,Published_Year,Price,Stock)
FROM '/Users/vishalmahto/Desktop/SQL_PROJECT/Books.csv'
DELIMITER ','
CSV HEADER;


COPY Customers(Customer_ID,Name,Email,Phone,City,Country)
FROM '/Users/vishalmahto/Desktop/SQL_PROJECT/Customers.csv'
DELIMITER ','
CSV HEADER;

COPY Orders(Order_ID,Customer_ID,Book_ID,Order_Date,Quantity,Total_Amount)
FROM '/Users/vishalmahto/Desktop/SQL_PROJECT/Orders.csv'
DELIMITER ','
CSV HEADER;


SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


--- 1) Retrive all books in the "fiction" genre

SELECT * FROM Books
WHERE genre = 'Fiction';


--- 2) Find books published after year 1950:

SELECT * FROM Books
	WHERE published_year > 1950;


--- list all the customers from the Canada

SELECT * FROM Customers
WHERE country = 'Canada';

--- Shows order placed in November 2023:
SELECT * FROM Orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

-- 5) Retrieve the total stock of books available:
SELECT SUM(stock) FROM Books;

-- 6) Find the details of the most expensive book:
SELECT * FROM Books ORDER BY price DESC LIMIT 1;

-- 7) Show all customers who ordered more than 1 quantity of a book:
SELECT c.name, o.quantity ,o.customer_ID,order_ID
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.quantity > 1;



-- 8) Retrieve all orders where the total amount exceeds $20:
SELECT * FROM Orders
WHERE total_amount > 20;

-- 9) List all genres available in the Books table:
SELECT DISTINCT genre
FROM Books;

-- 10) Find the book with the lowest stock:
SELECT * FROM Books ORDER BY stock;

-- 11) Calculate the total revenue generated from all orders:
SELECT SUM(total_amount) as Total_revenue From Orders;

-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:

SELECT b.genre , SUM(o.quantity) AS Total_Books_sold
FROM Orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY b.genre;

-- 2) Find the average price of books in the "Fantasy" genre:
SELECT AVG(price) AS avg_price_Fantasy_books
FROM Books
WHERE genre = 'Fantasy';



-- 3) List customers who have placed at least 2 orders:

SELECT customer_id, COUNT(order_id)
FROM Orders
GROUP BY customer_id
HAVING COUNT(order_id)>1;


-- 4) Find the most frequently ordered book:

SELECT
    o.book_id,
    b.title,
    COUNT(o.order_id) AS order_count
FROM Orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY o.book_id, b.title
ORDER BY order_count DESC
FETCH FIRST 1 ROW WITH TIES;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :

SELECT * FROM Books
WHERE genre= 'Fantasy'
ORDER BY price DESC LIMIT 3;


-- 6) Retrieve the total quantity of books sold by each author:
SELECT
    b.author,
    SUM(o.quantity) AS total_books_sold
FROM Orders o
JOIN Books b
    ON b.book_id = o.book_id
GROUP BY b.author
ORDER BY total_books_sold DESC;

-- 7) List the cities where customers who spent over $30 are located:
SELECT
    c.city,
    SUM(o.total_amount) AS spent
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING SUM(o.total_amount) > 30;


-- 8) Find the customer who spent the most on orders:
SELECT
    c.customer_id,
    c.name,
    SUM(o.total_amount) AS spent
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY spent DESC;

--9) Calculate the stock remaining after fulfilling all orders:


SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,  
	b.stock- COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o ON b.book_id=o.book_id
GROUP BY b.book_id ORDER BY b.book_id;















