create database example_data;
use example_data;
create table customers(customerid int primary key,
customer_name varchar(50) not null,address varchar(50));
insert into customers values(1,'Alice','New York'),(2,'Bob','LosAngles'),
(3,'David','New York'),(4,'jhon','Chicago');
select * from customers;
create table orders(order_id int primary key,order_date date not null,
customer_id int, foreign key(customer_id) references customers(customerid));
insert into orders values(101,'2026-09-11',1),(102,'2026-05-13',2),(103,'2025-09-11',1),
(104,'2026-01-03',2),(105,'2026-04-12',2),(106,'2026-04-12',3);
select * from orders;
-- join syntax
-- select column names from table1  type of join table2 on condition column;
-- select customername who have 
select customerid from customers
intersect
select customer_id from orders;

select distinct customer_name from customers inner join  orders 
on customers.customerid=orders.customer_id;
select c1.customer_name,count(order_id) from customers c1 inner join orders 
on c1.customerid=orders.customer_id group by c1.customerid;



use world;

-- find the countryname ,count of cities only the country with city count.
desc country;
desc city;
select c1.name,count(c1.code) from country c1 inner join city c2 on 
c1.code=c2.countrycode group by c1.code having count(c1.code)=1;


