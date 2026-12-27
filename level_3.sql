/*
---------------------------------------------
PROJECT: MOVIE RATINGS & ANALYTICS SYSTEM
LEVEL 03: SQL JOINS & RELATIONSHIPS
---------------------------------------------

FOCUS POINTS:
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- Table aliases
- Multiple-table joins
- Self joins
- Unmatched records
- Primary and foreign key relationships

QUESTIONS:

Q1.  Display every movie along with its ratings.
Q2.  Display usernames and the movies they have rated.
Q3.  Display all movies and their ratings, including movies without ratings.
Q4.  Display all users and their reviews, including users who haven't written reviews.
Q5.  Display all movies and their associated genres.
Q6.  Display usernames, movie titles and ratings for every rating.
Q7.  Display movie titles, genres and their release years.
Q8.  Display usernames, movie titles and review texts.
Q9.  Display usernames and the movies they have added to their watchlists.
Q10. Display all movies with their genres and average ratings.
Q11. Display all genres and their associated movies, including genres without movies.
Q12. Find movies that have never received a rating.
Q13. Find users who have never written a review.
Q14. Find pairs of movies released in the same year.
Q15. Display users who have both rated and reviewed the same movie.

===============================================================================
ANSWERS
===============================================================================
*/


-- Q1. Display every movie along with its ratings.
SELECT
    m.title,
    r.rating
FROM movies m
INNER JOIN ratings r
    ON m.movie_id = r.movie_id;


-- Q2. Display usernames and the movies they have rated.
SELECT
    u.username,
    m.title
FROM users u
INNER JOIN ratings r
    ON u.user_id = r.user_id
INNER JOIN movies m
    ON r.movie_id = m.movie_id;


-- Q3. Display all movies and their ratings,
-- including movies without ratings.
SELECT
    m.title,
    r.rating
FROM movies m
LEFT JOIN ratings r
    ON m.movie_id = r.movie_id;


-- Q4. Display all users and their reviews,
-- including users who haven't written reviews.
SELECT
    u.username,
    r.review_text
FROM users u
LEFT JOIN reviews r
    ON u.user_id = r.user_id;


-- Q5. Display all movies and their associated genres.
SELECT
    m.title,
    g.genre_name
FROM movies m
INNER JOIN movie_genres mg
    ON m.movie_id = mg.movie_id
INNER JOIN genres g
    ON mg.genre_id = g.genre_id;


-- Q6. Display usernames, movie titles and ratings for every rating.
SELECT
    u.username,
    m.title,
    r.rating
FROM users u
INNER JOIN ratings r
    ON u.user_id = r.user_id
INNER JOIN movies m
    ON r.movie_id = m.movie_id;


-- Q7. Display movie titles, genres and their release years.
SELECT
    m.title,
    g.genre_name,
    m.release_year
FROM movies m
INNER JOIN movie_genres mg
    ON m.movie_id = mg.movie_id
INNER JOIN genres g
    ON mg.genre_id = g.genre_id;


-- Q8. Display usernames, movie titles and review texts.
SELECT
    u.username,
    m.title,
    r.review_text
FROM users u
INNER JOIN reviews r
    ON u.user_id = r.user_id
INNER JOIN movies m
    ON r.movie_id = m.movie_id;


-- Q9. Display usernames and the movies they have added to their watchlists.
SELECT
    u.username,
    m.title
FROM users u
INNER JOIN watchlist w
    ON u.user_id = w.user_id
INNER JOIN movies m
    ON w.movie_id = m.movie_id;


-- Q10. Display all movies with their genres and average ratings.
SELECT
    m.title,
    g.genre_name,
    AVG(r.rating) AS avg_rating
FROM movies m
LEFT JOIN ratings r
    ON m.movie_id = r.movie_id
LEFT JOIN movie_genres mg
    ON m.movie_id = mg.movie_id
LEFT JOIN genres g
    ON mg.genre_id = g.genre_id
GROUP BY
    m.movie_id,
    m.title,
    g.genre_name;


-- Q11. Display all genres and their associated movies,
-- including genres without movies.
SELECT
    g.genre_name,
    m.title
FROM genres g
LEFT JOIN movie_genres mg
    ON g.genre_id = mg.genre_id
LEFT JOIN movies m
    ON mg.movie_id = m.movie_id;


-- Q12. Find movies that have never received a rating.
SELECT
    m.title
FROM movies m
LEFT JOIN ratings r
    ON m.movie_id = r.movie_id
WHERE r.rating_id IS NULL;


-- Q13. Find users who have never written a review.
SELECT
    u.username
FROM users u
LEFT JOIN reviews r
    ON u.user_id = r.user_id
WHERE r.review_id IS NULL;


-- Q14. Display pairs of movies released in the same year.
SELECT
    m1.title AS movie_1,
    m2.title AS movie_2,
    m1.release_year
FROM movies m1
INNER JOIN movies m2
    ON m1.release_year = m2.release_year
   AND m1.movie_id < m2.movie_id;


-- Q15. Display users who have both rated and reviewed the same movie.
SELECT
    u.username,
    m.title AS movie_title,
    re.review_text,
    ra.rating AS movie_rating
FROM users u
INNER JOIN reviews re
    ON u.user_id = re.user_id
INNER JOIN ratings ra
    ON re.movie_id = ra.movie_id
   AND re.user_id = ra.user_id
INNER JOIN movies m
    ON re.movie_id = m.movie_id;


/*
===============================================================================
END OF LEVEL 03
===============================================================================
*/
