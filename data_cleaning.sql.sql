
# finding missing Emails
SELECT *
FROM customers
WHERE email IS NULL;

# Find Invalid Product Prices
SELECT *
FROM products
WHERE price <= 0;

# Finding Duplicate Values
SELECT 
    customer_id,
    product_id,
    quantity,
    order_date,
    total_amount, 
    COUNT(*) AS duplicate_count
FROM orders
GROUP BY customer_id,product_id, quantity, order_date,total_amount
HAVING COUNT(*) > 1

# fixing missing emails
UPDATE customers
SET email = CONCAT('customer', customer_id, '@missing.com')
WHERE email IS NULL;

# Fix Invalid Product Price
UPDATE products
SET price = 20
WHERE product_id = 106;

# Fix duplicate Order
DELETE FROM payments   # first delete from a child class used as Foreign Key
WHERE order_id = 1009;

DELETE FROM orders   # then delete from order 
WHERE order_id = 1009;