USE superstore;
SELECT *
FROM `SQL_Sales_Dataset_200_Rows.xlsx - Sheet1`;
SELECT customer_name, region
FROM `SQL_Sales_Dataset_200_Rows.xlsx - Sheet1`;
SELECT *
FROM `SQL_Sales_Dataset_200_Rows.xlsx - Sheet1`
WHERE region = 'West';
SELECT category,
SUM(total_price) AS total_sales
FROM `SQL_Sales_Dataset_200_Rows.xlsx - Sheet1`
GROUP BY category;
SELECT AVG(total_price) AS average_order_value
FROM `SQL_Sales_Dataset_200_Rows.xlsx - Sheet1`;
SELECT COUNT(*) AS total_orders
FROM `SQL_Sales_Dataset_200_Rows.xlsx - Sheet1`;
SELECT customer_name,
SUM(total_price) AS total_spent
FROM `SQL_Sales_Dataset_200_Rows.xlsx - Sheet1`
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 10;
SELECT region,
SUM(quantity) AS total_quantity
FROM `SQL_Sales_Dataset_200_Rows.xlsx - Sheet1`
GROUP BY region;
SELECT product_name,
SUM(total_price) AS total_sales
FROM `SQL_Sales_Dataset_200_Rows.xlsx - Sheet1`
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;
SELECT order_id,
customer_name,
total_price,
CASE
    WHEN total_price >= 5000 THEN 'High Value'
    ELSE 'Low Value'
END AS order_type
FROM `SQL_Sales_Dataset_200_Rows.xlsx - Sheet1`;
SELECT *
FROM `SQL_Sales_Dataset_200_Rows.xlsx - Sheet1`
WHERE total_price >
(
    SELECT AVG(total_price)
    FROM `SQL_Sales_Dataset_200_Rows.xlsx - Sheet1`
);