create database foodhub_analysis;

use foodhub_analysis;

CREATE TABLE foodhub_orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_name VARCHAR(150),
    cuisine_type VARCHAR(50),
    cost_of_the_order DECIMAL(10,2),
    day_of_the_week VARCHAR(20),
    rating VARCHAR(20),
    food_preparation_time INT,
    delivery_time INT
);

select * from foodhub_orders
limit 10;

select count(*) as total_orders
from foodhub_orders;

#Check table structure
describe foodhub_orders;

#check missing ratings
select  rating, count(*) as total
from foodhub_orders
group by rating;

#Total Revenue
select sum(cost_of_the_order) as total_order_value
from foodhub_orders;

#Average Order values
select round(avg(cost_of_the_order),2) as average_order_value
from foodhub_orders;

#Most Popular Cuisine
select cuisine_type,
count(*) as total_orders
from foodhub_orders
group by cuisine_type
order by total_orders desc;

#Top 10 Restaurants
SELECT
    restaurant_name,
    COUNT(*) AS total_orders
FROM foodhub_orders
GROUP BY restaurant_name
ORDER BY total_orders DESC
LIMIT 10;

#Average Delivery Time
select round(avg(delivery_time), 2) as avg_delivery_time
from foodhub_orders;

#Weekday vs Weekend orders
SELECT
    day_of_the_week,
    COUNT(*) AS total_orders
FROM foodhub_orders
GROUP BY day_of_the_week
ORDER BY total_orders DESC;

#Most Expensive Orders
SELECT
    order_id,
    restaurant_name,
    cost_of_the_order
FROM foodhub_orders
ORDER BY cost_of_the_order DESC
LIMIT 10;

#Restaurant wise average ratings
SELECT
    restaurant_name,
    ROUND(AVG(CAST(rating AS DECIMAL(3,1))), 2) AS avg_rating,
    COUNT(rating) AS rated_orders
FROM foodhub_orders
WHERE rating <> 'Not given'
GROUP BY restaurant_name
HAVING COUNT(rating) >= 5
ORDER BY avg_rating DESC;

#Delivery Performance
SELECT
    CASE
        WHEN delivery_time <= 30 THEN 'Fast'
        WHEN delivery_time <= 45 THEN 'Medium'
        ELSE 'Slow'
    END AS delivery_category,
    COUNT(*) AS total_orders
FROM foodhub_orders
GROUP BY delivery_category;