--CREATING TABLES

   CREATE TABLE books (
	Book_id serial primary key,
	Title varchar(100),
	Author varchar(100),
	Genre varchar(50),
	Published_Year INT,
	Price numeric (10,2),
	Stock INT
);

SELECT * FROM BOOKS;


 CREATE TABLE customers(
	Customer_id serial primary key,
	Name varchar(100),
	Email varchar(100),
	Phone varchar(15),
	City varchar(50),
	Country varchar(150)
	);

SELECT * FROM CUSTOMERS;


 CREATE TABLE ORDERS (
	Order_id serial primary key,
	Customer_id INT REFERENCES Customers(Customer_id),
	Book_id int references Books(book_id),
	order_date DATE,
	Quantity int,
	Total_amount numeric(10,2)
	 );

 SELECT * FROM ORDERS;
 
	 -- Importing data into tables 
	 -- WE DID IT USING IMPORT FUNCTION

	 -------- Basic - intermediate queries


-- 1. Retrieve all books in the 'fiction' genre :

   Select * from books
   where genre = 'Fiction';

-- 2. Find books published after the year 1950 :

   Select * from books
   where published_year > 1950;

-- 3. List all the customers from canada:

 SELECT * FROM CUSTOMERS
 WHERE COUNTRY = 'Canada';

-- 4. Show orders placed in november 2023 :

 select * from orders
 where order_date between '2023-11-01' and '2023-11-30';

-- 5. Retrieve total stock of books available :

   Select sum(stock) as total_stock
   from books;

-- 6. Find the details of the  most expensive books:

  select * from books
 order by price desc limit 1;

-- 7. Show all the customers who have ordered more than one quantity :

   Select * from orders
   where quantity > 1;

 -- 8. Retrieve all orders where total amount exceeds $20:

    select * from orders  
	where total_amount>20;

-- 9. List all the genres available in the books table:

    select distinct genre from books;

-- 10. Find the books with the lowest stock:

 select * from books order by STOCK ASC limit 1;

-- 11. Calculate the total revenue generated from all orders:

   select 
   sum( total_amount) as revenue
   from orders;


  -------------- Advance queries

  -- 1. Retrieve the total no. of books sold for each genre:

    select * from orders;

	select * from books;

	select b.genre, sum(o.quantity) as total_bookie
	from orders o
	join
	books b
	on
	o.book_id=b.book_id
	group by b.genre;


 --- 2. Find the average price of books in the fantasy genre:

   select avg(price) as aver_price
   from books
   where genre = 'Fantasy';

--- 3. List customers who have placed atleast 2 orders:

	select o.customer_id, c.name, count(o.order_id) as orr_count
	from orders o
	join customers c
	on o.customer_id=c.customer_id
	group by o.customer_id, c.name
	having count(order_id)>=2;


 --- 4. Find the most frequently ordered books:

    select o.book_id, b.title, count(o.order_id) as order_couu
	from orders o
	join books b on o.book_id=b.book_id
	group by o.book_id, b.title
	order by order_couu desc limit 1;

--- 5. Show the top 3 most expensive books of fantasy genre:

   select * from books
   where genre='Fantasy'
   order by price desc limit 3;


 --- 6. Retrieve the total quantity of books sold by each author:

   select b.author, sum(o.quantity) as total_books_sold
   from orders o
   join books b
   on o.book_id=b.book_id
   group by b.author;

--- 7. List the cities where customers spent over $30 are located:

   select distinct c.city, total_amount
   from orders o
   join customers c on c.customer_id= o.customer_id
   where o.total_amount> 30;

-- 8. Find the customers who spend the most on orders:

  select c.customer_id, c.name, sum(o.total_amount) as totoamoo
  From orders o
  join customers c
  on c.customer_id=o.customer_id
  group by c.customer_id, c.name
  order by totoamoo desc limit 1;

 --- 9. Calculate the stock remaining after fulfilling the orders:


  select b.book_id, b.title, b.stock, coalesce(sum(o.quantity),0) as orderooo,
  b.stock - coalesce(sum(o.quantity),0) as reeeemm
  from books b
  left join orders o on b.book_id=o.book_id
  group by b.book_id order by book_id;
	