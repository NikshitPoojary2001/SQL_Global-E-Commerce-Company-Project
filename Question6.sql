-- 6. Country with Most Customers & Suppliers: Find the country_name that has the highest combined number of customers 
--    and suppliers.

SELECT 
    co.country_name,
    (COALESCE(cust.cnt_cust, 0) + COALESCE(supp.cnt_supp, 0)) AS combined_count
FROM countries co
LEFT JOIN (
    SELECT country_id, COUNT(*) AS cnt_cust
    FROM customers
    GROUP BY country_id
) cust ON co.country_id = cust.country_id
LEFT JOIN (
    SELECT country_id, COUNT(*) AS cnt_supp
    FROM suppliers
    GROUP BY country_id
) supp ON co.country_id = supp.country_id
ORDER BY combined_count DESC
LIMIT 1;
