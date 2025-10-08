-- 8. Average Order Value (AOV) by Country: Calculate the average total order value for each country. The total order
--    value is the sum of quantity * price_per_unit for all items in an order. Round the result to two decimal places.

SELECT 
    co.country_name,
    ROUND(AVG(order_totals.order_value), 2) AS average_order_value
FROM (
    -- Compute total value per order
    SELECT 
        o.order_id,
        o.customer_id,
        SUM(oi.quantity * oi.price_per_unit) AS order_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.customer_id
) AS order_totals
JOIN customers cu ON order_totals.customer_id = cu.customer_id
JOIN countries co ON cu.country_id = co.country_id
GROUP BY co.country_id, co.country_name
ORDER BY average_order_value DESC;
