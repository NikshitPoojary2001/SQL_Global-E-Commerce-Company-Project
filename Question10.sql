-- 10. Supplier's Most Popular Product: For each supplier_name, find the product_name that has been ordered the most
--     (based on total quantity). You should handle ties by listing all products that share the top ordered quantity for
--     a given supplier.

-- First, get total ordered quantity per supplier-product
WITH supplier_prod_qty AS (
    SELECT
        s.supplier_id,
        s.supplier_name,
        p.product_id,
        p.product_name,
        SUM(oi.quantity) AS total_qty
    FROM suppliers s
    JOIN products p ON p.category_id = p.category_id  -- placeholder; you must have a supplier-product relation
    JOIN order_items oi ON oi.product_id = p.product_id
    GROUP BY s.supplier_id, s.supplier_name, p.product_id, p.product_name
),

-- Next, find the max quantity per supplier
max_qty_per_supplier AS (
    SELECT
        supplier_id,
        MAX(total_qty) AS max_qty
    FROM supplier_prod_qty
    GROUP BY supplier_id
)

SELECT 
    spq.supplier_name,
    spq.product_name,
    spq.total_qty
FROM supplier_prod_qty spq
JOIN max_qty_per_supplier mqs
  ON spq.supplier_id = mqs.supplier_id
 AND spq.total_qty = mqs.max_qty
ORDER BY spq.supplier_name;
