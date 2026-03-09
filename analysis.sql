/*
FastKitchen Customer Behavior Analysis
Dataset: fastkitchen.orders and fastkitchen.users

This project analyzes customer ordering behavior for a fictional fast-food
restaurant. The analysis explores order values, order types, guest vs.
registered customers, and spending patterns across cities and zip codes.
*/


/* -----------------------------------------------------
1. Average Order Value
Purpose: Calculate the average total amount spent per order.
----------------------------------------------------- */

SELECT
    AVG(total) AS avg_total
FROM fastkitchen.orders;



/* -----------------------------------------------------
2. Compare Spending by Order Type
Purpose: Compare subtotal, tip, and total amounts
across onsite, carryout, and delivery orders.
----------------------------------------------------- */

SELECT
    order_type,
    AVG(subtotal) AS avg_subtotal,
    AVG(tip) AS avg_tip,
    AVG(total) AS avg_total
FROM fastkitchen.orders
GROUP BY order_type;



/* -----------------------------------------------------
3. Orders by Registered Users
Purpose: Count number of orders placed by registered users.
----------------------------------------------------- */

SELECT
    COUNT(*) AS registered_orders
FROM fastkitchen.orders
WHERE user_id IS NOT NULL;



/* -----------------------------------------------------
4. Orders by Guest Customers
Purpose: Count number of orders placed by guest customers.
----------------------------------------------------- */

SELECT
    COUNT(*) AS guest_orders
FROM fastkitchen.orders
WHERE user_id IS NULL;



/* -----------------------------------------------------
5. Number of Registered Users by City
Purpose: Identify cities with the highest number of users.
----------------------------------------------------- */

SELECT
    city,
    COUNT(*) AS total_users_by_city
FROM fastkitchen.users
GROUP BY city;



/* -----------------------------------------------------
6. Number of Users by City and Zip Code
Purpose: Explore geographic distribution of users.
----------------------------------------------------- */

SELECT
    city,
    zip,
    COUNT(*) AS total_users_by_city
FROM fastkitchen.users
GROUP BY city, zip;



/* -----------------------------------------------------
7. Combine Orders and Users Tables
Purpose: Join customer and order information.
Uses LEFT JOIN to keep all orders, including guests.
----------------------------------------------------- */

SELECT *
FROM fastkitchen.orders AS o
LEFT JOIN fastkitchen.users AS u
ON o.user_id = u.user_id;



/* -----------------------------------------------------
8. Highest Spending Registered Customer
Purpose: Identify the user who spent the most money.
----------------------------------------------------- */

SELECT
    u.user_id,
    u.zip,
    SUM(o.total) AS total_spent
FROM fastkitchen.orders AS o
LEFT JOIN fastkitchen.users AS u
ON o.user_id = u.user_id
WHERE u.user_id IS NOT NULL
GROUP BY u.user_id, u.zip
ORDER BY total_spent DESC
LIMIT 1;



/* -----------------------------------------------------
9. Average Order Value by Zip Code
Purpose: Compare spending patterns across geographic areas.
----------------------------------------------------- */

SELECT
    u.zip,
    AVG(o.total) AS avg_spent
FROM fastkitchen.orders AS o
LEFT JOIN fastkitchen.users AS u
ON o.user_id = u.user_id
GROUP BY u.zip;
