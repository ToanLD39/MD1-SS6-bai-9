SELECT
    p.name AS product_name,
    SUM(p.price * od.quantity) AS total_sales
FROM Product p
JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.name;

SELECT
    p.category,
    AVG(p.price * od.quantity) AS avg_sales
FROM Product p
JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.category;

SELECT
    p.category,
    AVG(p.price * od.quantity) AS avg_sales
FROM Product p
JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.category
HAVING AVG(p.price * od.quantity) > 20000000.00;

SELECT
    p.name AS product_name,
    SUM(p.price * od.quantity) AS total_sales
FROM Product p
JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.name
HAVING SUM(p.price * od.quantity) > (
    SELECT AVG(product_total)
    FROM (
        SELECT SUM(p2.price * od2.quantity) AS product_total
        FROM Product p2
        JOIN OrderDetail od2 ON p2.id = od2.product_id
        GROUP BY p2.id
    ) AS avg_product_sales
);

SELECT
    p.name AS product_name,
    COALESCE(SUM(od.quantity), 0) AS total_quantity_sold
FROM Product p
LEFT JOIN OrderDetail od ON p.id = od.product_id
GROUP BY p.name;
