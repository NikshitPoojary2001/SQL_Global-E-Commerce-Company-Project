-- 3. Total Sales Per Category: Calculate the total revenue (sum of quantity * price_per_unit) for each product category.
--    Order the results by revenue in descending order.

SELECT 
    c.category_name,
    SUM(oi.quantity * oi.price_per_unit) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_revenue DESC;
