/*
--------------------------------------------------
LEVEL 02: SQL FILTERING, SORTING & FUNCTIONS
--------------------------------------------------

FOCUS POINTS:
- SELECT and DISTINCT
- WHERE and comparison operators
- BETWEEN and IN
- AND, OR and NOT
- LIKE and pattern matching
- ORDER BY and LIMIT
- NULL handling
- Column aliases
- String functions
- Date functions
- Numeric functions

QUESTIONS:
Q1.  Display all movies.
Q2.  Display only movie titles and their release years.
Q3.  Display all unique movie languages.
Q4.  Display all movies released after 2015.
Q5.  Find movies released between 2000 and 2020.
Q6.  Find movies that are either in English or Hindi.
Q7.  Find movies that are not in English.
Q8.  Find movies with a duration greater than 120 minutes
     and released after 2010.
Q9.  Find movies that are either shorter than 100 minutes
     or longer than 180 minutes.
Q10. Find movies whose titles contain the word 'Love'.
Q11. Display all movies sorted by release year, newest first.
Q12. Display the 10 longest movies.
Q13. Display the five most recently joined users.
Q14. Find users who haven't provided their city.
Q15. Find movies that have no description.
Q16. Display movie titles and durations with readable column aliases.
Q17. Display all movie titles in uppercase.
Q18. Display the length of every movie title.
Q19. Display each movie's release year and calculate its age in years.
Q20. Display each rating with its value rounded to the nearest whole number.

===============================================================================
ANSWERS
===============================================================================
*/


-- Q1. Display all movies.
SELECT *
FROM movies;


-- Q2. Display only movie titles and their release years.
SELECT
    title,
    release_year
FROM movies;


-- Q3. Display all unique movie languages.
SELECT DISTINCT
    language
FROM movies;


-- Q4. Display all movies released after 2015.
SELECT *
FROM movies
WHERE release_year > 2015;


-- Q5. Find movies released between 2000 and 2020.
SELECT *
FROM movies
WHERE release_year BETWEEN 2000 AND 2020;


-- Q6. Find movies that are either in English or Hindi.
SELECT *
FROM movies
WHERE language IN ('English', 'Hindi');


-- Q7. Find movies that are not in English.
SELECT *
FROM movies
WHERE language != 'English';


-- Q8. Find movies longer than 120 minutes and released after 2010.
SELECT *
FROM movies
WHERE duration_minutes > 120
  AND release_year > 2010;


-- Q9. Find movies shorter than 100 minutes or longer than 180 minutes.
SELECT *
FROM movies
WHERE duration_minutes < 100
   OR duration_minutes > 180;


-- Q10. Find movies whose titles contain the word 'Love'.
SELECT *
FROM movies
WHERE title LIKE '%Love%';


-- Q11. Display all movies sorted by release year, newest first.
SELECT *
FROM movies
ORDER BY release_year DESC;


-- Q12. Display the 10 longest movies.
SELECT *
FROM movies
ORDER BY duration_minutes DESC
LIMIT 10;


-- Q13. Display the five most recently joined users.
SELECT *
FROM users
ORDER BY joined_at DESC
LIMIT 5;


-- Q14. Find users who haven't provided their city.
SELECT *
FROM users
WHERE city IS NULL;


-- Q15. Find movies that have no description.
SELECT *
FROM movies
WHERE description IS NULL;


-- Q16. Display movie titles and durations with readable column aliases.
SELECT
    title AS movie_title,
    duration_minutes AS movie_duration
FROM movies;


-- Q17. Display all movie titles in uppercase.
SELECT
    UPPER(title) AS movie_title
FROM movies;


-- Q18. Display the length of every movie title.
SELECT
    title,
    LENGTH(title) AS title_length
FROM movies;


-- Q19. Display each movie's release year and calculate its age in years.
SELECT
    title,
    release_year,
    YEAR(CURDATE()) - release_year AS movie_age_years
FROM movies;


-- Q20. Display each rating with its value rounded to the nearest whole number.
SELECT
    rating_id,
    user_id,
    movie_id,
    rating,
    ROUND(rating) AS rounded_rating
FROM ratings;


/*
===============================================================================
END OF LEVEL 02
===============================================================================
*/
