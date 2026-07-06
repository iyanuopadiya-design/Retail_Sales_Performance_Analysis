show databases;
create database if not exists retail_sales_data;
use retail_sales_data;
show tables;
select * from retail_sales_data;

-- Total Revenue by region
select region, SUM(net_revenue) AS total_revenue
FROM retail_sales_data
GROUP BY region
ORDER BY total_revenue DESC;

-- Top 5 customers by spending
select customer_name, sum(net_revenue) as spending
from retail_sales_data
Group by customer_name
Order by spending desc
limit 5;


-- Monthly revenue trend
select Year, Month, sum(net_revenue) as total_revenue, count(*) as total_orders
from retail_sales_data
Group by Year, Month
Order by Year,
	FIELD(Month,
               'January', 'February', 'March', 'April',
               'May', 'June', 'July', 'August',
               'September', 'October', 'November', 'December');
               
select * from retail_sales_data;

-- Return Rate by category
select category, count(*) AS total_orders, sum(is_returned) AS returned_orders,
    ROUND(SUM(is_returned) * 100.0 / COUNT(*), 2) AS return_rate_percent
from retail_sales_data
group by category;

-- Average delivery days by categories
select category, avg(delivery_days) as avg_delivery_days
from retail_sales_data
Group by category
Order by avg_delivery_days;

-- Highest performing Product
select product_name, sum(net_revenue) as revenue
from retail_sales_data
Group by product_name
Order by revenue DESC;

-- Revenue By Category
select category, sum(net_revenue) as total_revenue, 
	round(sum(net_revenue) * 100.0 / (select sum(net_revenue) from retail_sales_data),
        2) Revenue_Percentage
From retail_sales_data
Group by Category
Order by total_revenue DESC;

-- Customer with more than 5 orders
select customer_name, count(*) as total_orders
from retail_sales_data
group by customer_name
having count(*) > 5
Order by total_orders desc;

-- Month Over Onth revenue 
select Year, Month, SUM(net_revenue) as current_revenue,
    LAG(sum(net_revenue)) over (order by Year, FIELD(Month,
               'January', 'February', 'March', 'April',
               'May', 'June', 'July', 'August',
               'September', 'October', 'November', 'December')
    ) as previous_revenue
from retail_sales_data
group by Year, Month;

--
select product_name, sum(net_revenue) as total_revenue, sum(quantity) as total_quantity,
    sum(net_revenue) / sum(quantity) as revenue_per_unit
from retail_sales_data
group by product_name
having (sum(net_revenue) / sum(quantity)) >
(
    select avg(product_rpu)
    from (
        select
            sum(net_revenue) / sum(quantity) as product_rpu
        from retail_sales_data
        group by product_name
    ) as avg_table
)
order by revenue_per_unit DESC;

select * from retail_sales_data;

-- Sales Persons Rank by revenue 
select salesperson_id, 
total_revenue, rank() over (order by total_revenue desc) as revenue_rank
from (
    select
        salesperson_id,
        sum(net_revenue) as total_revenue
    from retail_sales_data
    group by salesperson_id
) t;

