# Total Revenue
SELECT 
    SUM(total_amount) as Total_Revenue
FROM orders;

# Top Customers
SELECT 
    c.customer_name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o 
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;


# Revenue By Country
SELECT 
    c.country, 
    SUM(o.total_amount) AS Revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.country
ORDER BY Revenue DESC;  


# Monthly Sales Trend
SELECT
    DATE_FORMAT(order_date, '%Y-%m') as Month,
    SUM(total_amount) AS Monthly_Sales
FROM orders
GROUP BY Month
ORDER BY Month ;

# Highest Revenue Products
SELECT 
    p.product_name,
    SUM(o.total_amount) as Top_Revenue
FROM products p 
JOIN orders o
ON p.product_id = o.product_id
GROUP BY p.product_name
ORDER BY Top_Revenue DESC;  

# Best Selling Products
SELECT
    p.product_name,
    SUM(o.quantity) AS Top_Quantity_Product
FROM products p 
JOIN orders o 
ON p.product_id = o.product_id
GROUP BY p.product_name
ORDER BY Top_Quantity_product DESC;

# WINDOW FUNCTION
# Customer Ranking
SELECT 
    c.customer_name,
    SUM(o.total_amount),

    RANK() OVER(
        ORDER BY SUM(o.total_amount) DESC
    ) AS Customer_Rank

FROM customers c 
JOIN orders o 
ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

# Customers Spending Above Average
SELECT
    o.customer_id,
    c.customer_name,
    
    SUM(total_amount) AS Total_Spent

FROM orders o 
JOIN customers c 
ON o.customer_id = c.customer_id
GROUP BY customer_id
HAVING Total_Spent >(
    SELECT AVG(total_amount)
    FROM orders
);

# Category Wise Revenue
SELECT
    p.category,
    SUM(o.total_amount) AS revenue
FROM products p
JOIN orders o
ON p.product_id = o.product_id
GROUP BY p.category
ORDER BY revenue DESC;

# Payment Method Analysis
SELECT
    payment_method,
    COUNT(*) AS Total_transactions
FROM payments
GROUP BY payment_method
ORDER BY Total_transactions DESC;

# KPI Reporting
SELECT
    COUNT(DISTINCT customer_id) as Total_customers,
    COUNT(order_id) AS total_orders,
    AVG(total_amount) AS Average_Order_Value,
    SUM(total_amount) AS Total_Revenue
FROM orders;