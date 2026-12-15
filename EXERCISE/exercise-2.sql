

-- Here's the Views table for Oracle to practice questions run once. 


CREATE TABLE Views (
  article_id NUMBER,
  author_id  NUMBER,
  viewer_id  NUMBER,
  view_date  DATE
);

INSERT INTO Views VALUES (1, 3, 5, DATE '2019-08-01');
INSERT INTO Views VALUES (1, 3, 6, DATE '2019-08-02');
INSERT INTO Views VALUES (2, 7, 7, DATE '2019-08-01');
INSERT INTO Views VALUES (2, 7, 6, DATE '2019-08-02');
INSERT INTO Views VALUES (4, 7, 1, DATE '2019-07-22');
INSERT INTO Views VALUES (3, 4, 4, DATE '2019-07-21');
INSERT INTO Views VALUES (3, 4, 4, DATE '2019-07-21');

COMMIT;



 
-- find the distinct viewer ids who viewed any article on 2019-08-01. 
-- Return the result ordered by viewer_id ascending.


SELECT DISTINCT viewer_id
FROM VIEWs
WHERE view_date = DATE '2019-08-01'
ORDER BY viewer_id;



-- Write a solution to find all views that happened in August 2019.
-- Return the result table ordered by view_date ascending, then article_id ascending.

SELECT * 
FROM VIEWS
WHERE view_date >= DATE '2019-08-01' 
    AND view_date < DATE '2019-09-01'
ORDER BY view_date;


-- Write a solution to list each article only once, along with its author.
-- Return the result table ordered by article_id ascending.


SELECT DISTINCT article_id, author_id
FROM VIEWS
ORDER BY article_id;



-- Write a solution to find all views where the viewer is not the author.
-- Return article_id, viewer_id, the date formatted as DD-MON-YYYY (named formatted_date), and the day of the week (named day_name).
-- Return the result table ordered by view_date ascending, then article_id ascending.


SELECT article_id,
       viewer_id,
       TO_CHAR(view_date, 'DD-MON-YYYY') AS formated_date,
       TO_CHAR(view_date, 'FMDay') 
FROM VIEWS
WHERE viewer_id <> author_id 
ORDER BY view_date, article_id;


-- Write a solution to report, for each author, the total number of views (total_views) and the number of different viewers (unique_viewers) across all their articles.
-- Only include authors with more than 1 unique viewer.
-- Return the result table ordered by total_views descending.


SELECT author_id,
COUNT(*) AS total_view,
COUNT(DISTINCT viewer_id)  as unique_viewers
FROM VIEWS
GROUP BY author_id
HAVING COUNT(DISTINCT viewer_id) > 1
ORDER BY total_views DESC;


-- Write a solution to find every pair of different viewers who viewed the same article.

SELECT DISTINCT v1.article_id,
       v1.viewer_id AS viewer_1,
       v2.viewer_id AS viewer_2
FROM views v1
JOIN views v2
  ON v1.article_id = v2.article_id
 AND v1.viewer_id  < v2.viewer_id
ORDER BY v1.article_id;


-- Write a solution to find the article(s) with the highest number of unique viewers. If there's a tie, return all tied articles.
-- Return article_id, author_id and unique_viewers, ordered by article_id ascending.


SELECT article_id,
    COUNT(DISTINCT viewer_id) as unique_viewer
FROM VIEWS
GROUP BY article_id 
HAVING COUNT(DISTINCT viewer_id) = (
    SELECT MAX(COUNT(DISTINCT viewer_id)) 
    FROM VIEWS
    GROUP BY article_id
    )
ORDER BY article_id;



SELECT article_id,
COUNT(DISTINCT viewer_id) as unique_viewer
FROM VIEWS
GROUP BY ARTICLE_ID
ORDER BY unique_viewer DESC
FETCH FIRST 1 ROWS WITH TIES;


-- Write a solution to find all authors who have never viewed any article (not their own and not anyone else's).

SELECT DISTINCT author_id
FROM views
WHERE author_id NOT IN (SELECT viewer_id FROM views)
ORDER BY author_id;
