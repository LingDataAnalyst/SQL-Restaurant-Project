
CREATE SCHEMA `restaurant_order`;
SHOW SCHEMAS LIKE 'restaurant%';

-- load tables by right click 'Table Data Inport Wizard'
USE `restaurant_order`;

-- explore data 
SELECT * 
FROM restaurant_db_data_dictionary;

-- clean data to be used 
DESCRIBE menu_items;
SELECT * 
FROM menu_items;
-- change column name to a readable name 
ALTER  table menu_items RENAME COLUMN ï»¿menu_item_id TO menu_item_id;

DESCRIBE order_details;
SELECT * 
FROM order_details;
-- change column name to a readable name 
ALTER  table order_details RENAME COLUMN ï»¿order_details_id TO order_details_id;

-- Objective 1: menu table
-- Q1. Find the number of items on the menu.
SELECT COUNT(DISTINCT item_name)
FROM menu_items;

-- Q2. What are the least and most expensive items on the menu? 
SELECT *
FROM menu_items
ORDER BY price 
LIMIT 1;
-- -- cheapest item:'113', 'Edamame', 'Asian', '5'

SELECT *
FROM menu_items
ORDER BY price DESC
LIMIT 1;
-- -- most expensive item: '130', 'Shrimp Scampi', 'Italian', '19.95'

-- Q3. How many Itaian dishes are on the menu? 
SELECT COUNT(*)
FROM menu_items
WHERE category = 'Italian'; 

-- Q4. What are the least and most expensive Italian dishes on the menu? 
SELECT item_name, price
FROM menu_items
WHERE category = 'Italian' 
ORDER BY price 
LIMIT 1;  -- cheapest Italian dish: 'Spaghetti', '14.5'

SELECT item_name, price
FROM menu_items
WHERE category = 'Italian' 
ORDER BY price DESC
LIMIT 1; -- most expensive Italian dish: 'Shrimp Scampi', '19.95'


-- Q5. How many dishes are in each category?
SELECT COUNT(*)
FROM menu_items
GROUP BY category; 


-- Q6. What is the average dish price within each category?
SELECT ROUND(AVG(price), 2) AS avg_price
FROM menu_items
GROUP BY category; 

-- Object 2: Order table
DESCRIBE order_details;
SELECT * 
FROM order_details;

-- Q1. What is the date range if the table?
SELECT MIN(order_date), MAX(order_date)
FROM order_details;

-- Q2. How many orders were made within this date range? How many items were ordered within this date range?
SELECT COUNT(DISTINCT order_id)
FROM order_details;

SELECT COUNT(*)
FROM order_details;

-- Q3 Which orders had the most number of items? 
SELECT order_id, COUNT(*)
FROM order_details
GROUP BY order_id
ORDER BY 2 DESC;

-- Q4. How many orders had more than 12 items? 
 SELECT COUNT(*) 
 FROM (
	SELECT order_id, COUNT(item_id) AS item_count
	FROM order_details
	GROUP BY order_id
	HAVING COUNT(item_id) > 12
	ORDER BY 2 DESC) 
    AS big_orders
;

-- OBJECTIVE 3: ANALYZE CUSTOMER BEHAVIOR
-- Q1. Combine the menu_items and order_details tables into a single table. 
SELECT * 
FROM order_details AS o
LEFT JOIN menu_items AS m
ON o.item_id = m.menu_item_id;

-- Q2. What were the least and most ordered items? What categoies were they in? 
SELECT  
    m.item_name, 
    COUNT(o.item_id) AS item_purchased, category
FROM order_details AS o
LEFT JOIN menu_items AS m
  ON o.item_id = m.menu_item_id
GROUP BY m.item_name, category
ORDER BY item_purchased;
-- from this query, we know American Hamburger sold the most and Mexican Chicken Tacos sold the least.

-- Q3. What were the top 5 orders that spent the most money?
SELECT  order_id, SUM(price) AS total_spend
FROM order_details AS o
LEFT JOIN menu_items AS m
ON o.item_id = m.menu_item_id
GROUP BY order_id
ORDER BY total_spend DESC 
LIMIT 5;
-- from this query, we know top 5 order_id are '440', '2075', '1957', '330', '2675' and order_id  '440'is the most spend order.

-- Q4. View the details of the highest spend order. What insights can you gather from the results?
SELECT  order_id, item_name, category, price
FROM order_details AS o
LEFT JOIN menu_items AS m
ON o.item_id = m.menu_item_id
WHERE order_id = 440;
-- from above query, we found out the most ordered food is Italian food: 'spaghetti', 'spaghetti & meatballs'  and 'Fettuccine Alfredo'


-- Q5. View the details of the top 5 hightest spend orders. What insights can you gather from the results?
SELECT  order_id, category, COUNT(*) AS item_num
FROM order_details AS o
LEFT JOIN menu_items AS m
ON o.item_id = m.menu_item_id
WHERE order_id in (440, 2075, 1957, 330, 2675)
GROUP BY order_id, category
ORDER BY item_num DESC;
-- from above query, we found out Italian ordered the most, they are also in the most expensive order. So we should keep Italain food on the menu. 

