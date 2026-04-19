SELECT 
    product_id,
    AVG(CASE WHEN quarter = 'Q1' THEN sales END) AS Q1_sales,
    AVG(CASE WHEN quarter = 'Q2' THEN sales END) AS Q2_sales,
    AVG(CASE WHEN quarter = 'Q3' THEN sales END) AS Q3_sales,
    AVG(CASE WHEN quarter = 'Q4' THEN sales END) AS Q4_sales,
    ((AVG(CASE WHEN quarter = 'Q4' THEN sales END) - AVG(CASE WHEN quarter = 'Q1' THEN sales END)) / AVG(CASE WHEN quarter = 'Q1' THEN sales END)) * 100 AS growth_rate
FROM 
    sales_data
GROUP BY 
    product_id
ORDER BY 
    growth_rate DESC;

CREATE TABLE sales_data (
    id INT PRIMARY KEY,
    product_id INT,
    quarter VARCHAR(10),
    sales DECIMAL(10, 2)
);

INSERT INTO sales_data (id, product_id, quarter, sales)
VALUES
(1, 1, 'Q1', 100.00),
(2, 1, 'Q2', 120.00),
(3, 1, 'Q3', 140.00),
(4, 1, 'Q4', 160.00),
(5, 2, 'Q1', 50.00),
(6, 2, 'Q2', 60.00),
(7, 2, 'Q3', 70.00),
(8, 2, 'Q4', 80.00),
(9, 3, 'Q1', 200.00),
(10, 3, 'Q2', 220.00),
(11, 3, 'Q3', 240.00),
(12, 3, 'Q4', 260.00);

CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(255)
);

INSERT INTO products (id, name)
VALUES
(1, 'Product A'),
(2, 'Product B'),
(3, 'Product C');

SELECT 
    p.name,
    AVG(CASE WHEN quarter = 'Q1' THEN sales END) AS Q1_sales,
    AVG(CASE WHEN quarter = 'Q2' THEN sales END) AS Q2_sales,
    AVG(CASE WHEN quarter = 'Q3' THEN sales END) AS Q3_sales,
    AVG(CASE WHEN quarter = 'Q4' THEN sales END) AS Q4_sales,
    ((AVG(CASE WHEN quarter = 'Q4' THEN sales END) - AVG(CASE WHEN quarter = 'Q1' THEN sales END)) / AVG(CASE WHEN quarter = 'Q1' THEN sales END)) * 100 AS growth_rate
FROM 
    sales_data sd
JOIN 
    products p ON sd.product_id = p.id
GROUP BY 
    p.name
ORDER BY 
    growth_rate DESC;

CREATE INDEX idx_product_id ON sales_data (product_id);
CREATE INDEX idx_quarter ON sales_data (quarter);