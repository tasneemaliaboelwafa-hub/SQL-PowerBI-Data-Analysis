create database BakeryCafe
use BakeryCafe

--1--
SELECT product_name,category,price
FROM products 
ORDER BY price desc
--2--
SELECT top 10 product_name,category,price
FROM products 
WHERE is_active = 1
ORDER BY price desc
--3--
SELECT product_name,category,price
FROM products 
WHERE (category='Cold Drinks' or category='Hot Drinks' )  and  price > 90
--4--
--a
SELECT product_name,category
FROM products
WHERE product_name like '%Croissant%' 
--p
SELECT product_name,category
FROM products
WHERE product_name like 'Iced%'
--5--
SELECT full_name,email,city,signup_date 
FROM customers
WHERE city in (N'الإسكندرية',N'الجيزة') and email is null and (signup_date >='2025-01-01' and signup_date <='2026-01-01')
--6--
SELECT TOP 10 order_id,channel,ordYer_date,total_amount
FROM [dbo].[orders]
WHERE channel='Delivery App' AND (order_date>= '2025-12-01'AND order_date < '2026-01-01')
ORDER BY total_amount DESC
--7--
--a
SELECT count(*) as total_customers
FROM [dbo].[customers]
where phone like '11%'
--p
SELECT count(*)
FROM [dbo].[customers]
where full_name like N'محمد%'
--8--
SELECT city,count(*) as total_customers
FROM customers
group by city
order by total_customers desc
--9--
SELECT channel,sum (total_amount) as total_amount,count (order_id) as total_order,avg (total_amount) as avg_amount
FROM orders
where order_status ='completed' and (order_date >='2025-01-01'and order_date <'2026-01-01')
group by channel
order by  total_order desc
--10--
SELECT category,avg(price) as avg_price ,count(product_id) as total_product
FROM products
group by category
having count (product_id) >=7
--11--
SELECT count (o.order_id) as count_order,sum(total_amount) as amount,c.full_name,c.customer_id
FROM customers as c
join orders as o
on c.customer_id=o.customer_id
where order_status='completed'
group by c.full_name,c.customer_id
having count (o.order_id)>=100
--12--
SELECT 
    o.order_id,
    CAST(o.order_date AS TIME) AS order_time,
    b.branch_name,
    COALESCE(c.full_name, 'Guest') AS customer_name,
    CASE 
        WHEN o.employee_id IS NULL THEN 'Delivery App'
        ELSE o.channel 
    END AS order_channel
FROM orders o
JOIN branches b 
    ON o.branch_id = b.branch_id
LEFT JOIN customers c 
    ON o.customer_id = c.customer_id
WHERE CAST(o.order_date AS DATE) = '2025-12-31'
ORDER BY order_time;
--13--
SELECT  category,sum (quantity),unit_price,sum(o.quantity*o.unit_price)
FROM order_items as o
join products as p
on o.product_id=p.product_id
join orders as os 
on o.order_id=os.order_id
where os.order_status='completed' and(os.order_date>='2025-01-01' and os.order_date<'2026-01-01')
group by category,unit_price

--14--
SELECT b.branch_name,b.city,area,COUNT(total_amount) AS count_order,SUM(o.total_amount) AS total_amount,COUNT(DISTINCT o.customer_id) AS count_customer
FROM orders as o
JOIN branches as  b 
on o.branch_id = b.branch_id
where o.order_status = 'Completed' AND( o.order_date >= '2025-01-01'AND o.order_date < '2026-01-01')
group by b.branch_name, b.city,area
order by total_amount DESC
--15--
SELECT TOP 10 e.full_name ,b.branch_name,COUNT(total_amount) AS count_amount,SUM(o.total_amount) AS total_amount
FROM orders o
JOIN employees e
on o.employee_id = e.employee_id
JOIN branches b
on e.branch_id = b.branch_id
WHERE o.order_status = 'Completed' AND( o.order_date >= '2025-01-01'AND o.order_date < '2026-01-01')
GROUP BY e.employee_id, e.full_name, b.branch_name
ORDER BY total_amount DESC
--16--
SELECT count(*) as customers
FROM customers as c
left JOIN orders as o
on o.customer_id=c.customer_id
where o.order_id is null
--17--
SELECT e.full_name,e.job_title,isnull (m.full_name,'No_Manager') as manager_name
FROM employees as e
left join employees as m
on e.manager_id=m.employee_id   
order by e.full_name
--18--
SELECT price,product_name,category
FROM products as p
where price > (select avg( price ) from products as pp where p.category=pp.category)
--19--
select count(*) as total_orders
from orders
where order_status='completed' and (order_date>='2025-01-01'and order_date<'2026-01-01')and
total_amount>(select avg(total_amount) from orders where order_status='completed' and (order_date>='2025-01-01'and order_date<'2026-01-01'))
--20--
SELECT COUNT(DISTINCT c.customer_id) AS breakfast
FROM customers c
JOIN orders o 
on c.customer_id = o.customer_id
JOIN order_items oe
on o.order_id = oe.order_id
JOIN products p 
on oe.product_id = p.product_id
WHERE o.order_status = 'Completed'AND p.category = 'Breakfast Meals'AND c.customer_id NOT IN
(SELECT oo.customer_id FROM orders oo JOIN order_items oii on oo.order_id = oii.order_id JOIN products pp on oii.product_id = pp.product_id where oo.order_status = 'Completed' AND pp.category = 'Hot Drinks')
--21--
SELECT p.product_id, p.product_name
FROM products p
WHERE p.product_id NOT IN (SELECT product_id FROM order_items)
--22--
Select 
Count(*) as [Counly] ,
SUM(total_amount) AS Total_Revenue ,
case
WHEN DATEPART(HOUR, order_date) BETWEEN 7 AND 11 THEN 'Morning'
WHEN DATEPART(HOUR, order_date) BETWEEN 12 AND 16 THEN 'Afternoon'
WHEN DATEPART(HOUR, order_date) BETWEEN 17 AND 20 THEN 'Evening'
else 'Night' 
end as timer
from orders
WHERE YEAR(order_date) = 2025 AND order_status = 'Completed'
Group by (case
WHEN DATEPART(HOUR, order_date) BETWEEN 7 AND 11 THEN 'Morning'
WHEN DATEPART(HOUR, order_date) BETWEEN 12 AND 16 THEN 'Afternoon'
WHEN DATEPART(HOUR, order_date) BETWEEN 17 AND 20 THEN 'Evening'
else 'Night' 
end );
--23--
SELECT channel,COUNT(*) AS total_orders,SUM(CASE WHEN order_status = 'Completed' THEN 1 ELSE 0 END) AS completed,
SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled,
SUM(CASE WHEN order_status = 'Refunded'  THEN 1 ELSE 0 END) AS refunded,
CAST(SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) * 100/ COUNT(*) AS DECIMAL(5,2)) AS cancel_pct FROM orders
WHERE (order_date >= '2025-01-01'AND order_date < '2026-01-01')
GROUP BY channel

--24--
WITH Customer_Spending AS (
Select
SUM(total_amount) AS Total_Spent ,
customer_id
from orders
Where order_status = 'Completed'  
AND customer_id IS NOT NULL
GROUP BY customer_id ) 
Select
COUNT(customer_id) AS Customer_Count , 
SUM(Total_Spent) AS Total_Segment_Revenue ,
	CASE	
		WHEN Total_Spent >= 10000 THEN 'VIP' 
		WHEN Total_Spent between 2000 and 9999  THEN 'Regular'
		WHEN Total_Spent < 2000  THEN 'Occasional'

	end as ti
from Customer_Spending
GROUP BY (CASE	
		WHEN Total_Spent >= 10000 THEN 'VIP' 
		WHEN Total_Spent between 2000 and 9999 THEN 'Regular'
		WHEN Total_Spent < 2000  THEN 'Occasional'
	end)
    --25--
WITH customerss as (
SELECT customer_id,SUM(total_amount) as total_amountt
FROM orders
WHERE order_status='completed' AND (order_date>='2025-01-01' AND order_date<'2026-01-01')
GROUP BY customer_id )
    
select avg(total_amountt)as avg_amountt,c.city,count(*) as count_cust
from customerss as cu
join customers as c
on c.customer_id=cu.customer_id
group by c.city
--26--

WITH monthh AS (
SELECT MONTH(order_date) AS month_number,SUM(total_amount) AS amountt
FROM orders 
WHERE order_status = 'Completed'AND (order_date >= '2025-01-01'AND order_date < '2026-01-01')
GROUP BY MONTH(order_date))
SELECT month_number,amountt
FROM monthh
WHERE amountt > (SELECT AVG(amountt) FROM monthh)
order by month_number
--27--
WITH product_rev AS (
SELECT p.category,p.product_name,SUM(oe.quantity * oe.unit_price) AS amountt
FROM order_items oe
JOIN orders o on oe.order_id = o.order_id
JOIN products p on oe.product_id = p.product_id
WHERE o.order_status = 'Completed'AND o.order_date >= '2025-01-01'AND o.order_date < '2026-01-01'
GROUP BY p.category, p.product_name )

SELECT category, product_name, amountt, rnk
FROM (SELECT category, product_name, amountt,DENSE_RANK() OVER (PARTITION BY category ORDER BY amountt DESC) AS rnk FROM product_rev) as rank
WHERE rnk <= 3 
--28--
WITH branchs AS (
SELECT b.branch_name,SUM(o.total_amount) AS amountt
FROM orders as  o
JOIN branches as b 
on o.branch_id = b.branch_id
WHERE o.order_status = 'Completed'AND (o.order_date >= '2025-01-01'AND o.order_date < '2026-01-01')
GROUP BY b.branch_name)

SELECT branch_name,amountt,amountt * 100.0 / SUM(amountt) OVER () AS per,SUM(amountt) OVER (ORDER BY amountt DESC) * 100.0/ SUM(amountt) OVER () AS per_amount
FROM branchs
--29--
WITH first_orders AS (
SELECT customer_id,channel,ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date) AS first_order
FROM orders )

SELECT channel,COUNT(*) AS count_customer
FROM first_orders
WHERE first_order = 1
GROUP BY channel
ORDER BY count_customer DESC
--30--
WITH monthh as (
SELECT MONTH(order_date) as month_number,SUM(total_amount) as amountt
FROM orders 
WHERE order_status ='Completed'AND (order_date >= '2025-01-01'AND order_date <'2026-01-01')
GROUP BY MONTH(order_date))

SELECT month_number,amountt,SUM(amountt) OVER (ORDER BY month_number) as running_total
FROM monthh
ORDER BY month_number
--31--
WITH monthh as(
SELECT MONTH(order_date) as month_number,SUM(total_amount) as amountt
FROM orders
WHERE order_status ='Completed'AND(order_date >= '2025-01-01'AND order_date < '2026-01-01')
GROUP BY MONTH(order_date))

SELECT month_number,amountt,
LAG(amountt) OVER (ORDER BY month_number) as lag_mom,(amountt - LAG(amountt) OVER (ORDER BY month_number)) * 100.0/ LAG(amountt) OVER (ORDER BY month_number) as per_lag
FROM monthh
ORDER BY month_number
--32--
WITH monthh as (
SELECT MONTH(order_date) as month_number,SUM(total_amount) as amountt
FROM orders 
WHERE order_status = 'Completed'AND (order_date >= '2025-01-01'AND order_date < '2026-01-01')
GROUP BY MONTH(order_date))

SELECT month_number,amountt,LEAD(amountt) OVER (ORDER BY month_number) AS next_month_revenue
FROM monthh
ORDER BY month_number
--33--
WITH order_gaps as (
SELECT order_date,lead(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) as lag_order_date
FROM orders
WHERE order_status = 'Completed')

SELECT AVG(DATEDIFF(DAY, lag_order_date, order_date) * 1.0) as avg_date
FROM order_gaps
WHERE lag_order_date IS NOT NULL
--34--
WITH yearr AS (
SELECT YEAR(order_date) AS year,SUM(total_amount) AS amountt
FROM orders
WHERE order_status = 'Completed'
GROUP BY YEAR(order_date))

SELECT year,amountt,LAG(amountt) OVER (ORDER BY year) AS year_revenue,(amountt - LAG(amountt) OVER (ORDER BY year)) * 100/ LAG(amountt) OVER (ORDER BY year) AS per_year
FROM yearr
ORDER BY year
--35--
CREATE VIEW dbo.vw_sales_detail as 
SELECT o.order_id,CAST(o.order_date as date)as order_day,datepart(HOUR,o.order_date)as order_hour,o.customer_id,b.branch_name,b.city,o.channel,o.payment_method,p.category,
p.product_name,oe.quantity,oe.unit_price,(oe.quantity * oe.unit_price) as amountt
FROM orders as o
JOIN order_items as oe 
on oe.order_id  = o.order_id
JOIN products as p    
on p.product_id = oe.product_id
JOIN branches as b    
on b.branch_id  = o.branch_id
WHERE o.order_status = 'Completed'
go
SELECT COUNT(*) as count_rows
FROM dbo.vw_sales_detail
--36--
CREATE VIEW dbo.vw_monthly_kpis as
SELECT YEAR(order_date)  as order_year,MONTH(order_date) as order_month,
COUNT(*)as completed_orders,COUNT(DISTINCT customer_id) as customers,SUM(total_amount) as revenue,AVG(total_amount) as aov
FROM orders 
WHERE order_status = 'Completed'
GROUP BY YEAR(order_date), MONTH(order_date)
GO
SELECT *
FROM dbo.vw_monthly_kpis
WHERE order_year = 2025
ORDER BY order_month
--37--
CREATE VIEW dbo.vw_customer_360 as
SELECT c.customer_id,c.full_name,c.gender,c.city,COUNT(*)as completed_orders,SUM(o.total_amount) as revenue,MAX(o.order_date) as last_order_date,
DATEDIFF(DAY, MAX(o.order_date),'2026-01-01') as days_since_last_order,CASE WHEN SUM(o.total_amount) >= 10000 THEN 'VIP'
WHEN SUM(o.total_amount) >= 2000  THEN 'Regular'ELSE 'Occasional'END as segment
FROM customers as c
JOIN orders as o on o.customer_id = c.customer_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_id, c.full_name, c.gender, c.city
GO
SELECT segment,COUNT(*)as customers,SUM(revenue)as total_spend
FROM dbo.vw_customer_360
GROUP BY segment
ORDER BY total_spend DESC
--38--
CREATE VIEW dbo.vw_branch_performance AS
SELECT b.branch_id,b.branch_name,YEAR(o.order_date)  AS order_year,COUNT(*)AS completed_orders,SUM(o.total_amount) AS revenue,AVG(o.total_amount) AS aov,
RANK() OVER (PARTITION BY YEAR(o.order_date)ORDER BY SUM(o.total_amount) DESC) AS branch_rank
FROM orders AS o
JOIN branches AS b ON b.branch_id = o.branch_id
WHERE o.order_status = 'Completed'
GROUP BY b.branch_id, b.branch_name, YEAR(o.order_date);
GO
SELECT *
FROM dbo.vw_branch_performance
WHERE order_year = 2025
ORDER BY branch_rank

