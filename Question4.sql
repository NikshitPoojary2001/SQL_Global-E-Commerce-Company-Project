-- 4. Customer's First Order: Find the customer_id, first_name, and regisration_date for all customers who made their
--    first order on the same day they registered.

SELECT 
    cu.customer_id,
    cu.first_name,
    cu.regisration_date
FROM customers cu
JOIN (
    SELECT 
        customer_id,
        MIN(order_date) AS first_order_date
    FROM orders
    GROUP BY customer_id
) AS first_orders ON cu.customer_id = first_orders.customer_id
WHERE cu.regisration_date = first_orders.first_order_date;

