--Employee Table

create table Employee(emp_id INT,emp_name varchar(50),salary FLOAT(20));
insert into Employee values(101,'Mohan',40000),
							(102,'James',50000),
							(103,'Robin',60000),
							(104,'Carol',70000),
							(105,'Alice',80000),
							(106,'Jimmy',90000)
select * from Employee

--Fetch only those employees whose salary is greater than the average salary of all the employees in the company

with average_salary (avg_sal) as 
	(select AVG(salary) from Employee)
select *
from Employee e , average_salary av
where e.salary > av.avg_sal;

		OR
		
with average_salary (avg_sal) AS
	(select AVG(salary) from Employee)
select * 
from Employee e
join average_salary av
on e.salary > av.avg_sal

-- Sales Table

CREATE TABLE Sales (store_id int,
					store_name varchar(50),
					product varchar(50),
					quantity int,
					cost float(20))

INSERT INTO Sales values (1,'Apple Orgnls 1','IPhone 12 Pro',1,1000),
						 (1,'Apple Orgnls 1','MacBook Pro 13',3,2000),
						 (1,'Apple Orgnls 1','Airpods Pro',2,280),
						 (2,'Apple Orgnls 2','IPhone 12 Pro',2,1000),
						 (3,'Apple Orgnls 3','IPhone 12 Pro',1,1000),
						 (3,'Apple Orgnls 3','MacBook Pro 13',1,2000),
						 (3,'Apple Orgnls 3','MacBook Air',4,1100),
						 (3,'Apple Orgnls 3','IPhone 12',2,1000),
						 (3,'Apple Orgnls 3','Airpods Pro',3,280),
						 (4,'Apple Orgnls 4','IPhone 12 Pro',2,1000),
						 (4,'Apple Orgnls 4','MacBook Pro 13',1,2500)
select * from Sales

--Find stores who's sales where better than the average sales accross all stores
--hint
1) Total Sales per each store -- Total_sales

select s.store_id, SUM(cost) as Total_sales_perStore
from Sales s
group by s.store_id

2) Find the average sales with respect all the stores -- Avg_sales

select avg(Total_sales_perStore) as avg_sales_for_all_stores
from (select s.store_id, SUM(cost) as Total_sales_perStore
		from Sales s
		group by s.store_id) x

3)Find the store where Total_sales > Avg_sales

--Without WITH Clause (Subquery)

SELECT * 
FROM (select s.store_id, SUM(cost) as Total_sales_perStore
		from Sales s
		group by s.store_id) total_sales
JOIN (select avg(Total_sales_perStore) as avg_sales_for_all_stores
		from (select s.store_id, SUM(cost) as Total_sales_perStore
		from Sales s
		group by s.store_id) x) avg_sales
ON total_sales.Total_sales_perStore > avg_sales.avg_sales_for_all_stores


--- CTE (WITH clause)

with total_sales (store_id,Total_sales_perStore) as
		(select s.store_id,SUM(cost) as Total_sales_perStore
		from Sales s
		group by s.store_id),
	 avg_sales (avg_sales_for_all_stores) as 
	    (select AVG(Total_sales_perStore) as avg_sales_for_all_stores
		from total_sales)
select *
from total_sales ts
JOIN avg_sales av
ON ts.Total_sales_perStore > av.avg_sales_for_all_stores




