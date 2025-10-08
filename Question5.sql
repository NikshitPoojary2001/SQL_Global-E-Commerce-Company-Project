-- 5. Unshipped Orders: Retrieve the order_id and order_date for all orders with a shipping_status of 'Unshipped'. 
--    Include the customer's full name (first_name and last_name).

SELECT 
    o.order_id,
    o.order_date,
    cu.first_name,
    cu.last_name
FROM orders o
JOIN customers cu ON o.customer_id = cu.customer_id
WHERE o.shipping_status = 'Unshipped';


