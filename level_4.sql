
/*
===============================================================================
PROJECT  : MOVIE RATINGS & ANALYTICS SYSTEM
LEVEL 04 : SQL AGGREGATIONS & DATA ANALYSIS
DATABASE : movie_ratings_db
===============================================================================

FOCUS POINTS:
- COUNT, SUM, AVG, MIN, MAX
- GROUP BY and HAVING
- CASE statements
- COALESCE and NULLIF
- Conditional aggregation
- Date grouping
- Percentage calculations
- Aggregate filtering

===============================================================================
QUESTIONS
===============================================================================

Q1.  Count the total number of movies.
Q2.  Find the average rating of all movies.
Q3.  Find the highest and lowest rating given.
Q4.  Count how many ratings each movie has received.
Q5.  Find the average rating for each movie.
Q6.  Find movies that have received more than 5 ratings.
Q7.  Find users who have rated more than 5 movies.
Q8.  Find the average rating for each genre.
Q9.  Find genres containing more than 5 movies.
Q10. Find the number of users from each city.
Q11. Categorize ratings as Excellent, Good, Average, or Poor.
Q12. Count how many ratings fall into each category.
Q13. Count excellent, good, average, and poor ratings separately.
Q14. Count how many users have written reviews and how many have not.
Q15. Find the percentage of users who have rated at least one movie.
Q16. Find the average rating for movies released in each year.
Q17. Find the year with the highest average movie rating.
Q18. Find the most active users based on ratings and reviews combined.
Q19. Find movies whose average rating is above 8.
Q20. Find highly rated movies that have received fewer than 5 ratings.

===============================================================================
ANSWERS
===============================================================================
*/

USE movie_ratings_db;


/* ============================================================================
   ANSWER 1: Count the total number of movies.
============================================================================ */

SELECT
    COUNT(*) AS total_movies
FROM movies;


/* ============================================================================
   ANSWER 2: Find the average rating of all movies.
============================================================================ */

SELECT
    ROUND(AVG(rating), 2) AS average_rating
FROM ratings;


/* ============================================================================
   ANSWER 3: Find the highest and lowest rating given.
============================================================================ */

SELECT
    MAX(rating) AS highest_rating,
    MIN(rating) AS lowest_rating
FROM ratings;


/* ============================================================================
   ANSWER 4: Count how many ratings each movie has received.
============================================================================ */

SELECT
    movie_id,
    COUNT(*) AS total_ratings
FROM ratings
GROUP BY movie_id
ORDER BY total_ratings DESC;


/* ============================================================================
   ANSWER 5: Find the average rating for each movie.
============================================================================ */

SELECT
    m.movie_id,
    m.title AS movie_name,
    ROUND(AVG(r.rating), 2) AS average_rating
FROM movies m
INNER JOIN ratings r
    ON m.movie_id = r.movie_id
GROUP BY
    m.movie_id,
    m.title
ORDER BY average_rating DESC;


/* ============================================================================
   ANSWER 6: Find movies that have received more than 5 ratings.
============================================================================ */

SELECT
    m.movie_id,
    m.title AS movie_name,
    COUNT(r.rating_id) AS rating_count
FROM movies m
INNER JOIN ratings r
    ON m.movie_id = r.movie_id
GROUP BY
    m.movie_id,
    m.title
HAVING COUNT(r.rating_id) > 5
ORDER BY rating_count DESC;


/* ============================================================================
   ANSWER 7: Find users who have rated more than 5 movies.
============================================================================ */

SELECT
    u.user_id,
    u.username,
    COUNT(r.rating_id) AS movies_rated
FROM users u
INNER JOIN ratings r
    ON u.user_id = r.user_id
GROUP BY
    u.user_id,
    u.username
HAVING COUNT(r.rating_id) > 5
ORDER BY movies_rated DESC;


/* ============================================================================
   ANSWER 8: Find the average rating for each genre.
============================================================================ */

SELECT
    g.genre_id,
    g.genre_name,
    ROUND(AVG(r.rating), 2) AS average_rating
FROM genres g
INNER JOIN movie_genres mg
    ON g.genre_id = mg.genre_id
INNER JOIN ratings r
    ON mg.movie_id = r.movie_id
GROUP BY
    g.genre_id,
    g.genre_name
ORDER BY average_rating DESC;


/* ============================================================================
   ANSWER 9: Find genres containing more than 5 movies.
============================================================================ */

SELECT
    g.genre_id,
    g.genre_name AS genre,
    COUNT(DISTINCT mg.movie_id) AS movie_count
FROM genres g
INNER JOIN movie_genres mg
    ON g.genre_id = mg.genre_id
GROUP BY
    g.genre_id,
    g.genre_name
HAVING COUNT(DISTINCT mg.movie_id) > 5
ORDER BY movie_count DESC;


/* ============================================================================
   ANSWER 10: Find the number of users from each city.
============================================================================ */

SELECT
    city,
    COUNT(*) AS total_users
FROM users
WHERE city IS NOT NULL
GROUP BY city
ORDER BY total_users DESC;


/* ============================================================================
   ANSWER 11: Categorize ratings as Excellent, Good, Average, or Poor.
============================================================================ */

SELECT
    rating,
    CASE
        WHEN rating >= 9 THEN 'Excellent'
        WHEN rating >= 7 THEN 'Good'
        WHEN rating >= 5 THEN 'Average'
        ELSE 'Poor'
    END AS rating_category
FROM ratings
ORDER BY rating DESC;


/* ============================================================================
   ANSWER 12: Count how many ratings fall into each category.
============================================================================ */

SELECT
    CASE
        WHEN rating >= 9 THEN 'Excellent'
        WHEN rating >= 7 THEN 'Good'
        WHEN rating >= 5 THEN 'Average'
        ELSE 'Poor'
    END AS rating_category,
    COUNT(*) AS total_ratings
FROM ratings
GROUP BY rating_category
ORDER BY total_ratings DESC;


/* ============================================================================
   ANSWER 13: Count excellent, good, average, and poor ratings separately.
============================================================================ */

SELECT
    COUNT(CASE WHEN rating >= 9 THEN 1 END) AS excellent,
    COUNT(CASE WHEN rating >= 7 AND rating < 9 THEN 1 END) AS good,
    COUNT(CASE WHEN rating >= 5 AND rating < 7 THEN 1 END) AS average,
    COUNT(CASE WHEN rating < 5 THEN 1 END) AS poor
FROM ratings;


/* ============================================================================
   ANSWER 14: Count users who have written reviews and users who have not.
============================================================================ */

SELECT
    COUNT(DISTINCT u.user_id) AS total_users,

    COUNT(DISTINCT r.user_id) AS users_who_reviewed,

    COUNT(DISTINCT u.user_id) -
    COUNT(DISTINCT r.user_id) AS users_without_reviews

FROM users u
LEFT JOIN reviews r
    ON u.user_id = r.user_id;


/* ============================================================================
   ANSWER 15: Find the percentage of users who have rated at least one movie.
============================================================================ */

SELECT
    ROUND(
        COUNT(DISTINCT r.user_id) * 100.0 /
        NULLIF(COUNT(DISTINCT u.user_id), 0),
        2
    ) AS percentage_of_active_users
FROM users u
LEFT JOIN ratings r
    ON u.user_id = r.user_id;


/* ============================================================================
   ANSWER 16: Find the average rating for movies released in each year.
============================================================================ */

SELECT
    m.release_year,
    ROUND(AVG(r.rating), 2) AS average_rating,
    COUNT(r.rating_id) AS total_ratings
FROM movies m
INNER JOIN ratings r
    ON m.movie_id = r.movie_id
GROUP BY m.release_year
ORDER BY m.release_year;


/* ============================================================================
   ANSWER 17: Find the year with the highest average movie rating.
============================================================================ */

SELECT
    m.release_year,
    ROUND(AVG(r.rating), 2) AS average_rating
FROM movies m
INNER JOIN ratings r
    ON m.movie_id = r.movie_id
GROUP BY m.release_year
ORDER BY average_rating DESC
LIMIT 1;


/* ============================================================================
   ANSWER 18: Find the most active users based on ratings and reviews combined.
============================================================================ */

SELECT
    u.user_id,
    u.username,

    COUNT(DISTINCT r.rating_id) AS total_ratings,

    COUNT(DISTINCT rv.review_id) AS total_reviews,

    COUNT(DISTINCT r.rating_id) +
    COUNT(DISTINCT rv.review_id) AS total_activity

FROM users u

LEFT JOIN ratings r
    ON u.user_id = r.user_id

LEFT JOIN reviews rv
    ON u.user_id = rv.user_id

GROUP BY
    u.user_id,
    u.username

ORDER BY total_activity DESC;


/* ============================================================================
   ANSWER 19: Find movies whose average rating is above 8.
============================================================================ */

SELECT
    m.movie_id,
    m.title AS movie_name,
    ROUND(AVG(r.rating), 2) AS average_rating
FROM movies m
INNER JOIN ratings r
    ON m.movie_id = r.movie_id
GROUP BY
    m.movie_id,
    m.title
HAVING AVG(r.rating) > 8
ORDER BY average_rating DESC;


/* ============================================================================
   ANSWER 20: Find highly rated movies that have received fewer than 5 ratings.
============================================================================ */

SELECT
    m.movie_id,
    m.title AS movie_name,
    ROUND(AVG(r.rating), 2) AS average_rating,
    COUNT(r.rating_id) AS total_ratings
FROM movies m
INNER JOIN ratings r
    ON m.movie_id = r.movie_id
GROUP BY
    m.movie_id,
    m.title
HAVING
    AVG(r.rating) >= 8
    AND COUNT(r.rating_id) < 5
ORDER BY
    average_rating DESC,
    total_ratings ASC;


/*
===============================================================================
END OF LEVEL 04
PROJECT: MOVIE RATINGS & ANALYTICS SYSTEM
===============================================================================
*/
