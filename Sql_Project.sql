Create Database sql_project;
use sql_project;
show tables;

describe orders;
describe books;
describe customers;

-- Making Relationship between Orders table to the Books Table and Customers Table
alter table orders add constraint foreign key(order_Id) references Books(book_ID);
alter table orders add constraint foreign key(order_Id) references Customers(customer_ID);

Describe orders;


-- 1) Retrieve all books in the "Fiction" genre:
Select * From books
where Genre = 'Fiction';


-- 2) Find books published after the year 1950:
Select * From books
Where Published_Year>1950;


-- 3) List all customers from the Canada:
select * From Customers
where Country = 'Canada';


-- 4) Show orders placed in November 2023:
Select * From Orders
where Order_Date Between '11-01-2023' and '11-30-2023';


-- 5) Retrieve the total stock of books available:
Select Sum(stock) As Total_Stock_Of_Books from books;


-- 6) Find the details of the most expensive book:
select * From books order by Price Desc Limit 1;


-- 7) Show all customers who ordered more than 1 quantity of a book:
Select * from Orders
Where Quantity > 1;


-- 8) Retrieve all orders where the total amount exceeds $20:
Select * From orders
Where Total_Amount > 20;

-- 9) List all genres available in the Books table:
Select distinct Genre from Books;


-- 10) Find the book with the lowest stock:
Select * From books
Order by Stock
Limit 1;


-- 11) Calculate the total revenue generated from all orders:
Select Sum(Total_Amount) As Total_Revene From Orders;

-- 12) Retrieve the total number of books sold for each genre:

select b.Genre, Sum(o.Quantity) As Books_Sold
From Orders o 
Join Books b
ON b.Book_ID = o.Order_ID
Group by b.Genre;

-- 12) Find the average price of books in the "Fantasy" genre:
SELECT AVG(price) AS Average_Price
FROM Books
WHERE Genre = 'Fantasy';

-- 13) List customers who have placed at least 2 orders:
Select c.customer_ID, c.Name, count(o.Order_ID) As Count
From Orders o
Join customers c
On o.Customer_ID = c.Customer_ID
Group by c.name, o.customer_id
Having Count(c.Customer_ID) >=2;


-- 14) Find the most frequently ordered book:
Select o.Book_ID, b.Title, count(o.order_ID) as Book_Count
From Books b
Join Orders o on o.Book_ID = b.Book_ID
Group by b.Title, o.book_ID
Order by Book_Count Desc
Limit 1;



-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
Select * from Books
Where Genre = 'Fantacy'
Order by Price Desc 
Limit 3;




