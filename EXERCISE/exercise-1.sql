



-- We’ll use the Customer table for all 12 exercises in this set.

CREATE TABLE Customer (
    id          NUMBER(10) PRIMARY KEY,
    name        VARCHAR2(50),
    referee_id  NUMBER(10),
    CONSTRAINT fk_customer_referee
        FOREIGN KEY (referee_id) REFERENCES Customer (id)
);

INSERT INTO Customer (id, name, referee_id) VALUES (1, 'Will', NULL);
INSERT INTO Customer (id, name, referee_id) VALUES (2, 'Jane', NULL);
INSERT INTO Customer (id, name, referee_id) VALUES (3, 'Alex', 2);
INSERT INTO Customer (id, name, referee_id) VALUES (4, 'Bill', NULL);
INSERT INTO Customer (id, name, referee_id) VALUES (5, 'Zack', 1);
INSERT INTO Customer (id, name, referee_id) VALUES (6, 'Mark', 2);

COMMIT;


-- find the names of all customers who were not referred by customer 2
-- Include customers who have no recorded referee.

SELECT name
FROM customer 
WHERE referee_id <> 2 
OR referee_id IS NULL;



-- Find all customers who have a recorded referee.
-- Return name and referee_id. Sort the results by referee_id

SELECT name, referee_id
FROM customer 
WHERE referee_id IS NOT NULL
ORDER BY referee_id;


-- return the customer’s name as customer_name and the referee’s name as referee_name. 
-- Sort the results by customer name alphabetically.

SELECT c.name as customer_name,
       r.name as referee_name
FROM customer c, customer r 
WHERE c.referee_id = r.id
ORDER BY  c.name;



-- For each customer who referred at least one person, 
-- return their referee_id and the number of customers they referred as referral_count. 
-- Sort by referral_count from highest to lowest.

SELECT referee_id,
    COUNT(*) AS referel_count
FROM customer 
WHERE referee_id IS NOT NULL
GROUP BY referee_id
ORDER BY referel_count DESC;



-- Return the id and name of every customer who referred zero people. 
-- Sort the results by id in ascending order.

SELECT id, name
FROM customer 
WHERE id IN (
    SELECT id 
    FROM customer 
    MINUS 
    SELECT referee_id 
    FROM customer
)
ORDER BY id;


SELECT id, name
FROM customer 
WHERE id NOT IN (
    SELECT REFEREE_ID
    FROM customer 
    WHERE referee_id IS NOT NULL
    )
ORDER BY id;




-- Rank every customer by how many people they directly referred.
-- Include customers with zero referrals.
-- Return id, name, referral_count, and referral_rank. Sort by rank, then by id.

WITH referral_counts AS (
    SELECT c.id,
           c.name,
           (SELECT COUNT(*)
            FROM Customer r
            WHERE r.referee_id = c.id) AS referral_count
    FROM Customer c
)
SELECT id,
       name,
       referral_count,
       DENSE_RANK() OVER (ORDER BY referral_count DESC) AS referral_rank
FROM referral_counts
ORDER BY referral_rank, id;


-- Find customers whose direct referral count is greater than the average across all customers.
-- Include customers with zero referrals when calculating the average.
-- Return id, name, and referral_count, sorted by referral count from highest to lowest. I

WITH referral_counts AS (
    SELECT c.id,
           c.name,
           (SELECT COUNT(*)
            FROM Customer r
            WHERE r.referee_id = c.id) AS referral_count
    FROM Customer c
)
SELECT id, name, referral_count
FROM referral_counts
WHERE referral_count > (
    SELECT AVG(referral_count)
    FROM referral_counts
)
ORDER BY referral_count DESC, id;


WITH customer_stats AS (
    SELECT c.id,
           c.name,
           COUNT(r.id) AS referral_count,
           AVG(COUNT(r.id)) OVER () AS avg_referrals
    FROM Customer c
    LEFT JOIN Customer r
      ON r.referee_id = c.id
    GROUP BY c.id, c.name
)
SELECT id, name, referral_count
FROM customer_stats
WHERE referral_count > avg_referrals
ORDER BY referral_count DESC, id;


-- For each customer who referred at least one person, 
-- return their name as referee_name and the name of their first referred customer as first_customer. 
-- For this exercise, “first” means the referred customer with the smallest id

WITH numbered_referrals AS (
    SELECT name,
           referee_id,
           ROW_NUMBER() OVER (
               PARTITION BY referee_id
               ORDER BY id
           ) AS referral_number
    FROM Customer
    WHERE referee_id IS NOT NULL
)
SELECT r.name AS referee_name,
       n.name AS first_customer
FROM numbered_referrals n
INNER JOIN Customer r
  ON r.id = n.referee_id
WHERE n.referral_number = 1
ORDER BY r.id;


SELECT r.name AS referee_name,
       c.name AS first_customer
FROM Customer r
INNER JOIN Customer c ON c.referee_id = r.id
WHERE c.id = (
    SELECT MIN(id)
    FROM Customer
    WHERE referee_id = r.id
)
ORDER BY r.id;






-- For each referee, return their name and the name of the customer 
-- they referred with the largest customer ID. Show only referees who referred someone. 
-- Sort by referee ID.


WITH ranked_customers AS (
    SELECT name,
           referee_id,
           ROW_NUMBER() OVER (
               PARTITION BY referee_id
               ORDER BY id DESC
           ) AS rn
    FROM Customer
    WHERE referee_id IS NOT NULL
)
SELECT r.name AS referee_name,
       c.name AS last_customer
FROM ranked_customers c
INNER JOIN Customer r ON r.id = c.referee_id
WHERE c.rn = 1
ORDER BY r.id; 
