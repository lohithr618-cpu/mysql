use example_data;
show tables;
select * from customers left join orders on
customers.customerid= orders.customer_id;

-- find the customername who haven't order anything
select customer_name from customers left join orders 
on customers.customerid=orders.customer_id where order_id is null;

use world;
-- find the country name which has no cities
select * from country;
select * from city;
select country.name from country left join city on 
country.code=city.countrycode where city.countrycode is null;

-- find the customer  names who's order count is 0 or 1;
use example_data;
select customer_name from customers left join orders 
on customers.customerid=orders.customer_id group by customers.customerid having count(orders.customer_id) in (0,1);

use world;
-- find the countryname which has atmost 2 official langguages
use world;
desc country;
desc countrylanguage;
select * from countrylanguage;
select * from country left join countrylanguage on country.Code=countrylanguage.CountryCode;

select country.name,count(countrylanguage.countrycode) from country left join countrylanguage on 
country.code=countrylanguage.countrycode 
where countrylanguage.IsOfficial=1
group by  country.code
having count(*)<=2;

use example_data;
create table product(p_id char(3) primary key,
                    p_name varchar(50),
                    cost int);
                    
create table order_details(
                         ord_id int,
                         p_id char(3),
                         quantity int,
                         primary key(ord_id,p_id), 
                         foreign key(ord_id) references orders(order_id),
                         foreign key(p_id) references product(p_id));
show tables;                    
insert into product values('p01','laptop',500),('p02','watch',300),('p03','mobile',200),('p04','ac',300);

insert into order_details values(101,'p01',1),(102,'p02',1),(103,'p01',1),(104,'p03',2),(105,'p01',1),(106,'p03',4);

#find the all customer name along with product name which are ordered by them
select customer_name,p_name from customers left join orders on customers.customerid=orders.customer_id 
join order_details on orders.order_id=order_details.ord_id 
join product on order_details.p_id=product.p_id;
