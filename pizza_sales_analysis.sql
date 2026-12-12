CREATE DATABASE PizzaDeep;
use PizzaDeep;
show tables;
select * from pizza_sales;

SELECT ROUND(SUM(total_price),2) AS Total_Revenue
FROM pizza_sales;

SELECT ROUND(SUM(total_price) / COUNT(DISTINCT order_id),2) AS Averages_Order_Value
FROM pizza_sales;

SELECT SUM(quantity) AS Total_Pizza_Sold
FROM Pizza_Sales;

SELECT COUNT(Distinct order_id) AS Total_Orders
FROM Pizza_Sales;

SELECT ROUND(SUM(quantity)/COUNT(Distinct Order_id),2) AS Average_Pizzas_Per_Order
FROM Pizza_Sales;

/* Daily Trends for Total Orders */
SELECT 
	DAYNAME(STR_TO_DATE(order_date, '%d-%m-%Y')) AS order_day,
    COUNT(DISTINCT order_id) AS total_orders
FROM Pizza_Sales
GROUP BY order_day;

/* Hourly Trend for Total Orders */
SELECT 
	HOUR(order_time) AS order_hour,
    COUNT(DISTINCT order_id) AS total_orders
FROM Pizza_Sales
GROUP BY order_hour;

/* Monthly Trends for Total Order */
SELECT 
	MONTHNAME(STR_TO_DATE(order_date, '%d-%m-%Y')) AS order_month,
    COUNT(DISTINCT order_id) AS total_orders
FROM Pizza_Sales
GROUP BY order_month;

# Percentage of Sales by Pizza Category
SELECT 
    pizza_category,
    ROUND(SUM(total_price), 2) AS total_sales,
    CONCAT(ROUND(SUM(total_price) * 100.0 / (SELECT SUM(total_price) FROM Pizza_Sales), 2), '%') AS pct_of_sales
FROM Pizza_Sales
GROUP BY pizza_category
ORDER BY pct_of_sales DESC;

# Percentage of Sales by Pizza Size
SELECT 
    pizza_size,
    ROUND(SUM(total_price), 2) AS total_sales,
    CONCAT(ROUND(SUM(total_price) * 100.0 / (SELECT SUM(total_price) FROM Pizza_Sales), 2), '%') AS pct_of_sales
FROM Pizza_Sales
GROUP BY pizza_size
ORDER BY pct_of_sales DESC;

# Total Pizzas Sold by Pizza Category
SELECT 
	pizza_category,
	COUNT(distinct order_id) as total_pizza_sold
FROM Pizza_Sales
GROUP BY pizza_category;

# Top 5 Best Selling by Total Pizzas Sold
SELECT 
	pizza_name,
    sum(total_price) AS total_pizza_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_pizza_sold DESC
LIMIT 5;

# Top 5 Best Seller by Revenue, Total Quantity and Total Orders
SELECT 
	pizza_category,
	ROUND(SUM(quantity * unit_price),2) AS Revenue,
    SUM(DISTINCT quantity) AS Total_Quantity,
    COUNT(DISTINCT order_id) AS Total_Order
FROM pizza_sales
GROUP BY pizza_category
ORDER BY Total_Quantity DESC
LIMIT 5;

	


