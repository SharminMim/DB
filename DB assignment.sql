--Create a table named customers.

create table customers(
customer_id int generated always as identity,
first_name text,
last_name text,
date_of_birth DATE NOT NULL,
phone text,
address text,
city text,
state text,
points int
);

-- showing the table
select * from customers;

-- insert data into customers table
insert into customers(first_name,last_name,
date_of_birth,phone,address,city,state,points)values
('Babara','MacCaffrey','1986-03-28','781-932-9754','Sage Terrace','Waltham','MA','1273'),
('Ines','Brushfield','1986-04-13','804-427-9456','14187 Commercial Trail','Hampton','VA','947'),
('Freddi','Boagey','1985-02-07','719-724-7869','251 Springs Junction','Colorado Springs','MA','2967'),
('Ambur','Roseburgh','1974-04-14','407-231-8017','30 Arapahoe Terrace','Orlando','FL','457'),
('Clemmie','Betchley','1973-11-07','','5 Spohn Circle','Arlington','FL','3675')
;

--Show only 2 members whose points are more than 1000.
select customer_id,first_name,last_name,points 
from customers
where points>1000
order by points desc
limit 2;

--Find the customers whose age is from 1980 to 1990 or points less than 1000.
select customer_id,first_name,last_name,date_of_birth,points
from customers
where date_of_birth
between '1980-01-01' and '1990-12-31'
or points <1000

--Order the customers by points in ascending order.
select customer_id,first_name,last_name,points 
from customers
order by points asc;

--Find the customer whose name contains 'burgh' using a Regular Expression.
select customer_id,first_name,last_name 
from customers 
where first_name ~* 'burgh'
or last_name ~* 'burgh';

--Find a customer who does not have a phone number.
select customer_id,first_name,last_name,phone
from customers 
where phone='';

--Change the 'Date of Birth' column name to 'dob'.
alter table customers
rename column date_of_birth to dob;

-- showing the table
select * from customers;

--Find the max point holder customer name.
select customer_id,first_name,last_name,points
from customers 
order by points desc 
limit 1;

--Write a query that show how many customers lives in state wise
select state,
	count(*) as num_customers
	from customers 
	group by state
	order by num_customers desc;

--Execute a query for the following scenario. 
--If customers have points less than 1000, they are bronze members. 
--If customers have points of more than 1000 and less than 2000, they are silver members. 
--If customers have points of more than 2000 and less than 3000, they are gold members. 
--If customers have points of more than 3000, they are platinum members.
select customer_id,first_name,last_name,points,
CASE
	when points<1000 THEN 'Bronze Member'
	when points >=1000 and points <2000 then 'Silver Member'
	when points >=2000 and points <3000 then 'Gold Member'
	else 'Platinum Member'
END as membership
from customers;










