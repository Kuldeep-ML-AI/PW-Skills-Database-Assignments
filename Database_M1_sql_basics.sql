-- ========================
-- PART 1: SQL BASICS
-- ========================

-- Q1: Create employees table with constraints
CREATE TABLE employees (
    emp_id INT PRIMARY KEY NOT NULL,
    emp_name TEXT NOT NULL,
    age INT CHECK (age >= 18),
    email VARCHAR(100) UNIQUE,
    salary DECIMAL DEFAULT 30000
);

-- Q2: Purpose of constraints
-- Constraints are used to enforce rules at the table level.
-- Example constraints: NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK, DEFAULT

-- Q3: NOT NULL and Primary Key
-- The NOT NULL constraint prevents NULL values in a column.
-- A primary key cannot have NULLs because it must uniquely identify each row.

-- Q4: Add/Remove constraints
-- Add:
ALTER TABLE employees ADD CONSTRAINT chk_salary CHECK (salary >= 0);
-- Remove:
ALTER TABLE employees DROP CONSTRAINT chk_salary;

-- Q5: Violating constraints
-- Violations raise errors.
-- Example: inserting NULL into NOT NULL column: ERROR: null value in column "emp_name" violates not-null constraint

-- Q6: Modify products table
 CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(50),
    price DECIMAL(10, 2));

ALTER TABLE products ADD PRIMARY KEY (product_id);
ALTER TABLE products ALTER COLUMN price SET DEFAULT 50.00;

-- Q7: INNER JOIN example
CREATE TABLE classes (
    class_id INT PRIMARY KEY,
    class_name VARCHAR(50)
);
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    class_id INT,
    FOREIGN KEY (class_id) REFERENCES classes(class_id)
);

SELECT s.student_name, c.class_name
FROM students s
INNER JOIN classes c ON s.class_id = c.class_id;

-- Q8: LEFT JOIN with orders
-- orders(order_id, customer_id, product_id)
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);

-- customers(customer_id, customer_name)
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- products(product_id, product_name) 
DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    order_id INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

SELECT o.order_id, c.customer_name, p.product_name
FROM products p
LEFT JOIN orders o ON p.order_id = o.order_id
LEFT JOIN customers c ON o.customer_id = c.customer_id;


-- Q9: SUM() with INNER JOIN

-- Create products table
DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50)
);

-- Create sales table
DROP TABLE IF EXISTS sales;
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    amount INT,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

SELECT p.product_name, SUM(s.amount) AS total_sales
FROM products p
INNER JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_name;

-- Q10: INNER JOIN across 3 tables
DROP TABLE IF EXISTS order_details;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

-- Create customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);

-- Create orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Create order_details table
CREATE TABLE order_details (
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

SELECT o.order_id, c.customer_name, od.quantity
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN order_details od ON o.order_id = od.order_id;

-- ================================
-- PART 2: MAVEN MOVIES SQL QUERIES
-- ================================

-- 1. Primary & Foreign Keys in Maven Movies
-- Primary: film.film_id, actor.actor_id, customer.customer_id
-- Foreign: film_actor.film_id, rental.customer_id

-- 2. List all details of actors
SELECT * FROM actor;

-- 3. List all customer information
SELECT * FROM customer;

-- 4. List different countries
SELECT DISTINCT country FROM country;

-- 5. Display all active customers
SELECT * FROM customer WHERE active = 1;

-- 6. Rental IDs for customer ID 1
SELECT rental_id FROM rental WHERE customer_id = 1;

-- 7. Films with rental duration > 5
SELECT * FROM film WHERE rental_duration > 5;

-- 8. Total films with replacement cost > 15 and < 20
SELECT COUNT(*) FROM film WHERE replacement_cost > 15 AND replacement_cost < 20;

-- 9. Count of unique actor first names
SELECT COUNT(DISTINCT first_name) FROM actor;

-- 10. First 10 customer records
SELECT * FROM customer LIMIT 10;

-- 11. First 3 customers whose name starts with 'b'
SELECT * FROM customer
WHERE LOWER(first_name) LIKE 'b%'
LIMIT 3;

-- 12. First 5 'G' rated movies
SELECT title FROM film WHERE rating = 'G' LIMIT 5;

-- 13. Find all customers whose first name starts with "a"
SELECT * FROM customer
WHERE LOWER(first_name) LIKE 'a%';

-- 14. Find all customers whose first name ends with "a"
SELECT * FROM customer
WHERE LOWER(first_name) LIKE '%a';

-- 15. Display the first 4 cities which start and end with ‘a’
SELECT * FROM city
WHERE LOWER(city) LIKE 'a%a'
LIMIT 4;

-- 16. Find all customers whose first name has "NI" in any position
SELECT * FROM customer
WHERE UPPER(first_name) LIKE '%NI%';

-- 17. Find all customers whose first name has "r" in the second position
SELECT * FROM customer
WHERE LOWER(first_name) LIKE '_r%';

-- 18. Find all customers whose first name starts with "a" and are at least 5 characters long
SELECT * FROM customer
WHERE LOWER(first_name) LIKE 'a%' AND LENGTH(first_name) >= 5;

-- 19. Find all customers whose first name starts with "a" and ends with "o"
SELECT * FROM customer
WHERE LOWER(first_name) LIKE 'a%o';


-- 20. PG and PG-13 movies
SELECT * FROM film WHERE rating IN ('PG', 'PG-13');

-- 21. Films length between 50 and 100
SELECT * FROM film WHERE length BETWEEN 50 AND 100;

-- 22. Top 50 actors
SELECT * FROM actor LIMIT 50;

-- 23. Distinct film IDs from inventory
SELECT DISTINCT film_id FROM inventory;

-- =======================
-- AGGREGATE FUNCTIONS
-- =======================

-- Q1: Total number of rentals
SELECT COUNT(*) FROM rental;

-- Q2: Average rental duration
SELECT AVG(rental_duration) FROM film;

-- Q3: Customer names in UPPER
SELECT UPPER(first_name), UPPER(last_name) FROM customer;

-- Q4: Extract month from rental date
SELECT rental_id, EXTRACT(MONTH FROM rental_date) AS rental_month FROM rental;

-- =======================
-- GROUP BY
-- =======================

-- Q5: Rental count per customer
SELECT customer_id, COUNT(*) AS rental_count FROM rental GROUP BY customer_id;

-- Q6: Total revenue by store
SELECT store_id, SUM(amount) AS total_revenue
FROM payment
JOIN staff ON payment.staff_id = staff.staff_id
GROUP BY store_id;

-- Q7: Rentals per category
SELECT c.name AS category, COUNT(*) AS rental_count
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name;

-- Q8: Average rental rate by language
SELECT l.name AS language, AVG(f.rental_rate)
FROM film f
JOIN language l ON f.language_id = l.language_id
GROUP BY l.name;

-- =======================
-- JOINS
-- =======================

-- Q9: Movie, customer who rented
SELECT f.title, c.first_name, c.last_name
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN customer c ON r.customer_id = c.customer_id;

-- Q10: Actors in "Gone with the Wind"
SELECT a.first_name, a.last_name
FROM film f
JOIN film_actor fa ON f.film_id = fa.film_id
JOIN actor a ON fa.actor_id = a.actor_id
WHERE f.title = 'Gone with the Wind';

-- Q11: Total amount spent per customer
SELECT c.first_name, c.last_name, SUM(p.amount) AS total_spent
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id;

-- Q12: Movies rented by customers in London
SELECT c.first_name, c.last_name, f.title
FROM customer c
JOIN address a ON c.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE ci.city = 'London';

-- ========================
-- WINDOWS FUNCTIONS
-- ========================

-- 1. Rank customers by total spending
WITH customer_totals AS (
    SELECT 
        customer_id,
        SUM(amount) AS total_spent
    FROM payment
    GROUP BY customer_id
)
SELECT
    customer_id,
    total_spent,
    RANK() OVER (ORDER BY total_spent DESC) AS `rank`
FROM customer_totals
ORDER BY `rank`;



-- 2. Cumulative revenue per film
SELECT film_id, rental_date,
       SUM(amount) OVER (PARTITION BY film_id ORDER BY rental_date) AS cumulative_revenue
FROM payment
JOIN rental USING (rental_id)
JOIN inventory USING (inventory_id);

-- 3. Avg rental duration for similar lengths
SELECT film_id, length, rental_duration,
       AVG(rental_duration) OVER (PARTITION BY length) AS avg_duration
FROM film;

-- 4. Top 3 films per category
WITH FilmRanks AS (
    SELECT 
        c.name AS category, 
        f.title, 
        COUNT(r.rental_id) AS rental_count,
        RANK() OVER (
            PARTITION BY c.name 
            ORDER BY COUNT(r.rental_id) DESC
        ) AS film_rank
    FROM film f
    JOIN film_category fc ON f.film_id = fc.film_id
    JOIN category c ON fc.category_id = c.category_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY c.name, f.title
)
SELECT *
FROM FilmRanks
WHERE film_rank <= 3
ORDER BY category, film_rank, rental_count DESC;

-- 5. Calculate the difference in rental counts between each customer's total rentals and the average rentals across all customers.
WITH customer_rentals AS (
    SELECT 
        customer_id,
        COUNT(rental_id) AS total_rentals
    FROM rental
    GROUP BY customer_id
)
SELECT 
    customer_id,
    total_rentals,
    total_rentals - AVG(total_rentals) OVER () AS rental_diff
FROM customer_rentals
ORDER BY rental_diff DESC;


-- 6. Find the monthly revenue trend for the entire rental store over time. 
SELECT 
    DATE_FORMAT(payment_date, '%Y-%m') AS month,
    SUM(amount) AS monthly_revenue,
    SUM(SUM(amount)) OVER (ORDER BY DATE_FORMAT(payment_date, '%Y-%m')) AS cumulative_revenue
FROM payment
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY month;


-- 7. Identify the customers whose total spending on rentals falls within the top 20% of all customers.
WITH customer_spending AS (
    SELECT 
        customer_id,
        SUM(amount) AS total_spent
    FROM payment
    GROUP BY customer_id
),
ranked_customers AS (
    SELECT 
        customer_id,
        total_spent,
        NTILE(5) OVER (ORDER BY total_spent DESC) AS quintile
    FROM customer_spending
)
SELECT customer_id, total_spent
FROM ranked_customers
WHERE quintile = 1
ORDER BY total_spent DESC;


-- 8. Calculate the running total of rentals per category, ordered by rental count.
WITH category_rentals AS (
    SELECT 
        c.name AS category,
        COUNT(r.rental_id) AS rental_count
    FROM category c
    JOIN film_category fc ON c.category_id = fc.category_id
    JOIN film f ON fc.film_id = f.film_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY c.name
)
SELECT 
    category,
    rental_count,
    SUM(rental_count) OVER (ORDER BY rental_count DESC) AS running_total
FROM category_rentals
ORDER BY rental_count DESC;


-- 9. Find the films that have been rented less than the average rental count for their respective categories.
WITH film_rentals AS (
    SELECT 
        c.name AS category,
        f.title,
        COUNT(r.rental_id) AS rental_count,
        AVG(COUNT(r.rental_id)) OVER (PARTITION BY c.name) AS avg_category_rentals
    FROM film f
    JOIN film_category fc ON f.film_id = fc.film_id
    JOIN category c ON fc.category_id = c.category_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY c.name, f.title
)
SELECT *
FROM film_rentals
WHERE rental_count < avg_category_rentals
ORDER BY category, rental_count;


-- 10. Identify the top 5 months with the highest revenue and display the revenue generated in each month.
WITH monthly_revenue AS (
    SELECT 
        DATE_FORMAT(payment_date, '%Y-%m') AS month,
        SUM(amount) AS monthly_revenue,
        RANK() OVER (ORDER BY SUM(amount) DESC) AS revenue_rank
    FROM payment
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
)
SELECT *
FROM monthly_revenue
WHERE revenue_rank <= 5
ORDER BY revenue_rank;

-- ========================
-- Normalisation & CTE Assignment Queries for Sakila (Mavenmovies) Database
-- ========================

-- =======================
-- 1. First Normal Form (1NF)
-- =======================
-- Example: If a table stores multiple phone numbers in a single column, it violates 1NF.
-- Solution: Create a separate table for phone numbers with a foreign key to customer_id.

-- =======================
-- 2. Second Normal Form (2NF)
-- =======================
-- Example: A table with composite primary key (film_id, actor_id) storing film title redundantly violates 2NF.
-- Solution: Move film title into film table and keep only keys in film_actor.

-- =======================
-- 3. Third Normal Form (3NF)
-- =======================
-- Example: If customer table stored both city_id and city_name, city_name depends on city_id (transitive dependency).
-- Solution: Keep only city_id in customer and store city_name in city table.

-- =======================
-- 4. Normalisation Process (example)
-- =======================
-- Step 1: Remove repeating groups (1NF)
-- Step 2: Eliminate partial dependencies (2NF)
-- Step 3: Eliminate transitive dependencies (3NF)

-- =======================
-- 5. CTE Basics: Distinct actor names & film counts
-- =======================
WITH actor_films AS (
    SELECT a.actor_id, CONCAT(a.first_name, ' ', a.last_name) AS actor_name, COUNT(fa.film_id) AS film_count
    FROM actor a
    JOIN film_actor fa ON a.actor_id = fa.actor_id
    GROUP BY a.actor_id, actor_name
)
SELECT * FROM actor_films;

-- =======================
-- 6. CTE with Joins: Film title, language name, rental rate
-- =======================
WITH film_lang AS (
    SELECT f.film_id, f.title, l.name AS language_name, f.rental_rate
    FROM film f
    JOIN language l ON f.language_id = l.language_id
)
SELECT * FROM film_lang;

-- =======================
-- 7. CTE for Aggregation: Total revenue per customer
-- =======================
WITH customer_revenue AS (
    SELECT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name, SUM(p.amount) AS total_revenue
    FROM customer c
    JOIN payment p ON c.customer_id = p.customer_id
    GROUP BY c.customer_id, customer_name
)
SELECT * FROM customer_revenue;

-- =======================
-- 8. CTE with Window Functions: Rank films by rental duration
-- =======================
WITH film_rank AS (
    SELECT film_id, title, rental_duration,
           RANK() OVER (ORDER BY rental_duration DESC) AS duration_rank
    FROM film
)
SELECT * FROM film_rank;

-- =======================
-- 9. CTE and Filtering: Customers with >2 rentals
-- =======================
WITH rental_counts AS (
    SELECT customer_id, COUNT(rental_id) AS rental_count
    FROM rental
    GROUP BY customer_id
    HAVING COUNT(rental_id) > 2
)
SELECT rc.customer_id, c.first_name, c.last_name, rc.rental_count
FROM rental_counts rc
JOIN customer c ON rc.customer_id = c.customer_id;

-- =======================
-- 10. CTE for Date Calculations: Rentals per month
-- =======================
WITH monthly_rentals AS (
    SELECT DATE_FORMAT(rental_date, '%Y-%m') AS rental_month, COUNT(*) AS rental_count
    FROM rental
    GROUP BY DATE_FORMAT(rental_date, '%Y-%m')
)
SELECT * FROM monthly_rentals;

-- =======================
-- 11. CTE and Self-Join: Pairs of actors in same film
-- =======================
WITH actor_pairs AS (
    SELECT fa1.film_id, fa1.actor_id AS actor1, fa2.actor_id AS actor2
    FROM film_actor fa1
    JOIN film_actor fa2 ON fa1.film_id = fa2.film_id AND fa1.actor_id < fa2.actor_id
)
SELECT ap.film_id, a1.first_name AS actor1_first, a1.last_name AS actor1_last,
       a2.first_name AS actor2_first, a2.last_name AS actor2_last
FROM actor_pairs apstaff
JOIN actor a1 ON ap.actor1 = a1.actor_id
JOIN actor a2 ON ap.actor2 = a2.actor_id;

-- =======================
-- 12. Recursive CTE: Staff hierarchy by manager
-- =======================
WITH RECURSIVE staff_hierarchy AS (
    SELECT staff_id, first_name, last_name, reports_to AS manager_id, 1 AS level
    FROM staff
    WHERE reports_to IS NULL
    UNION ALL
    SELECT s.staff_id, s.first_name, s.last_name, s.reports_to, sh.level + 1
    FROM staff s
    JOIN staff_hierarchy sh ON s.reports_to = sh.staff_id
)
SELECT * FROM staff_hierarchy;
