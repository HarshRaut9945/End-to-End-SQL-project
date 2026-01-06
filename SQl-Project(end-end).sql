-- create iTable
DROP table if exists Books;

create table Books(
Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);

DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);
     select * from Books;
     SELECT * FROM Customers;
    SELECT * FROM Orders;

   -- Import Data into Books Table
 \copy Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'C:/Users/Lenovo/OneDrive/Documents/Data set/sql/Books.csv'
CSV HEADER;

-- Retrve all book in the 'fiction' genre

 
 SELECT * FROM Books 
WHERE Genre='Fiction';

- 2) Find books published after the year 1950:

	   SELECT * FROM Books 
	   where Published_Year >1950;
- 3) List all customers from the Canada:

 SELECT * FROM Customers where  Country='Canada';
 -- 4) Show orders placed in November 2023:

  SELECT * FROM Orders where   Order_Date='2023-11-30';
 
-- 5) Retrieve the total stock of books available:

	 select Sum(stock) As  Total_Stock
	 from Books;
	 
-- 6) Find the details of the most expensive book:
  select * from Books
  order by price Desc
   limit 1;

-- 7) Show all customers who ordered more than 1 quantity of a book:

select * from orders
where  quantity>1;

-- 8) Retrieve all orders where the total amount exceeds $20:

 select * from orders
 where  total_amount>20;

 -- 9) List all genres available in the Books table:
 SELECT DISTINCT genre FROM Books;

 -- 10) Find the book with the lowest stock:

  select * from Books
  order by stock
  limit 1;
  -- 11 Calculate the total revenge  from all orders
     select SUM(Total_Amount) as Revenue from orders

	 
  -- Advance Questions : 
  
 1)--Retrieve the total number of books sold for each genre:

     select b.Genre,SUM(o.Quantity) As Total_Books_sold
	 from Orders o
	 join Books b ON o.Book_ID =b.Book_ID
	 group by b.genre;

-- 2  Find the average price of books in the "fantasy" genre ;

select avg(price) as Average_prices
from Books
where Genre='Fantasy';

-- 3) List customer who have placed at least 2 orders;

select o.customer_id,c.name,count(o.order_id) as order_count
from orders o
join customers c ON c.customer_id=o.customer_id
group by o.customer_id,c.name
having count(order_id) >=2;

-- 4) Find the most frequent ordered book 
select o.Book_id,b.title,count(o.order_id) as order_count
from orders o
join books b on o.Book_id=b.Book_id
group by o.Book_id,b.title
order by order_count desc limit 1;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre

select * from books
where genre='Fantasy'
order by price desc limit 3;
	 
-- 6)Retrive the total quantity of books sold by each author

select b.author,sum(o.quantity) as Total_books_Sold
from orders o 
join books b on o.Book_id=b.Book_id
group by b.author;

-- 7) List the cities where customers who spent over $30 are located 

select distinct c.city
from orders o 
join customers c on o.customer_id=c.customer_id
where o.total_amount>30;

-- 8) Find the customers who spent the most on oders:

select c.Customer_ID,c.name,sum(o.Total_Amount) as Total_spend
from orders o
join Customers c on o.customer_id=c.customer_id
group by  c.Customer_ID,c.name
order by  Total_spend desc limit 1;


 













      

 
 
        
  
 
   
