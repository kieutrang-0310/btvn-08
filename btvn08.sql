create database ss8;
use ss8;

create table products(
product_id int primary key,
product_name varchar(100),
price decimal,
stock_quantity int
);

create table customers (
customer_id int primary key,
customer_name varchar(100),
city varchar(100)
);

create table orders(
order_id int,
customer_id int,
primary key (order_id , customer_id) ,
order_date date,
total_amount decimal
);
-- đếm tổng số sản phẩm
SELECT COUNT(*) AS total_products
FROM Products;
-- tổng giá trị các đơn hàng
SELECT SUM(total_amount) AS total_revenue
FROM Orders;
-- giá trung binhf
SELECT AVG(price) AS average_price
FROM Products;
-- đơn hàng có giá trị lớn nhất
SELECT MAX(total_amount) AS max_order_amount
FROM Orders;
-- đơn hàng có giá trị nhỏ nhất
SELECT MIN(total_amount) AS min_order_amount
FROM Orders;
-- đếm số khách hàng đến từ thành phố hà nội
SELECT COUNT(*) AS hanoi_customers_count
FROM Customers
WHERE city = 'Hanoi';

-- bài 2
create table employees(
employee_id int primary key,
full_name varchar(100),
department varchar(100),
salary decimal,
hire_date date
);
SELECT COUNT(*) AS number_of_employees
FROM Employees;
SELECT SUM(salary) AS total_monthly_salary
FROM Employees;
SELECT AVG(salary) AS average_salary
FROM Employees;
SELECT MAX(salary) AS highest_salary
FROM Employees;
SELECT MIN(salary) AS lowest_salary
FROM Employees;
SELECT MIN(hire_date) AS earliest_hire_date
FROM Employees;SELECT SUM(salary) AS it_department_salary
FROM Employees
WHERE department = 'IT';

-- Bài 3
create table books(
book_id int primary key,
title varchar(100),
author varchar(100),
publication_year int,
pages int
);

create table borrowingRecords(
record_id int primary key,
book_id int, 
foreign key (book_id) references books(book_id),
borrow_date date
);
SELECT COUNT(*) AS total_books
FROM Books;
SELECT SUM(pages) AS total_pages_in_library
FROM Books;
SELECT AVG(pages) AS average_pages_per_book
FROM Books;
SELECT MIN(publication_year) AS oldest_book_year
FROM Books;
SELECT MAX(publication_year) AS newest_book_year
FROM Books;
SELECT MIN(borrow_date) AS first_borrow_date
FROM BorrowingRecords;
SELECT COUNT(*) AS books_after_2000
FROM Books
WHERE publication_year > 2000;

-- Bài 4
create table products(
product_id int primary key,
prodcut_name varchar(100),
category varchar(100),
price decimal
);

create table orders(
order_id int primary key,
customer_id int,
order_date date,
total_amount decimal
);

SELECT 
    category, 
    COUNT(*) AS number_of_products
FROM Products
GROUP BY category;
SELECT 
    customer_id, 
    SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id;
SELECT 
    category,
    COUNT(*) AS product_count,
    AVG(price) AS avg_price,
    MAX(price) AS max_price,
    MIN(price) AS min_price
FROM Products
GROUP BY category;
SELECT 
    customer_id,
    SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
HAVING SUM(total_amount) > 1000;
SELECT 
    category,
    COUNT(*) AS product_count
FROM Products
GROUP BY category
HAVING COUNT(*) > 5;
SELECT 
    customer_id,
    SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 3;

















