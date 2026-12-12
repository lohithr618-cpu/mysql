select * from customers;
insert into customers values(5,'Teja','Chicago');

#find the person have same address of new york
select c1.customer_name from customers c1  join customers c2 on c1.address=c2.address 
and c1.customerid <> c2.customerid where c1.address='New York';

create table employee(
                     emp_id int primary key,
                     emp_name varchar(50) not null,
                     mrg_id int,
                     foreign key(mrg_id) references employee(emp_id));

insert into employee values(2,'ram',null),(1,'sai',2),(3,'sam',2),(4,'ali',3);
select * from employee;

#find the employee, manager name
select e1.emp_name as Employee,e2.emp_name as Manager from employee e1 join employee e2 on e1.mrg_id=e2.emp_id;

show tables;
select * from customers cross join orders;

select * from customers natural join orders;

-- find the all customers along orders products, and also the products with no order count
select customer_name,p_name from customers left join  orders on customers.customerid= orders.customer_id left join 
order_details on orders.order_id= order_details.ord_id left join product on order_details.p_id=product.p_id
union
select customer_name,p_name from customers right join orders on customers.customerid=orders.customer_id right join 
order_details on orders.order_id=order_details.ord_id right join product on order_details.p_id=product.p_id;