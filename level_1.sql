/*
-------------------------------------------
PROJECT: MOVIE RATINGS & ANALYTICS SYSTEM
LEVEL 01: DATABASE & TABLE FUNDAMENTALS
-------------------------------------------

FOCUS POINTS:
- CREATE DATABASE
- USE
- SHOW DATABASES
- SHOW TABLES
- DESCRIBE
- CREATE TABLE
- INSERT
- UPDATE
- DELETE
- ALTER TABLE
- TRUNCATE
- DROP
- TRANSACTIONS

QUESTIONS:

Q1.  Display all databases available on your MySQL server.
Q2.  Select the Movie Ratings database for use.
Q3.  Display all tables inside the selected database.
Q4.  Display the structure of the movies table.
Q5.  Create a temporary table named practice_genres with the following columns.
Q6.  Insert one genre into the practice_genres table.
Q7.  Insert three additional genres in a single SQL statement.
Q8.  Update the popularity score of Action from 92.50 to 95.00.
Q9.  Delete the Comedy genre from the practice table.
Q10. Add a new column named created_at to the practice table.
Q11. Modify the genre_name column to allow up to 80 characters.
Q12. Rename the popularity_score column to popularity.
Q13. Increase the popularity of Action to 99, but then undo the change using a transaction.
Q14. Remove all records from the practice_genres table without deleting the table itself.
Q15. Delete the temporary practice table completely.

===============================================================================
ANSWERS
===============================================================================
*/


-- Q1. Display all databases available on your MySQL server.
SHOW DATABASES;


-- Q2. Select the Movie Ratings database for use.
USE movie_ratings_db;


-- Q3. Display all tables inside the selected database.
SHOW TABLES;


-- Q4. Display the structure of the movies table.
DESCRIBE movies;


-- Q5. Create a practice table named practice_genres.
CREATE TABLE IF NOT EXISTS practice_genres (
    genre_id INT PRIMARY KEY,
    genre_name VARCHAR(50) NOT NULL UNIQUE,
    popularity_score DECIMAL(5,2)
);


-- Q6. Insert one genre into the practice_genres table.
INSERT INTO practice_genres (
    genre_id,
    genre_name,
    popularity_score
)
VALUES (1, 'Action', 92.50);


-- Q7. Insert three additional genres in a single SQL statement.
INSERT INTO practice_genres (
    genre_id,
    genre_name,
    popularity_score
)
VALUES
    (2, 'Comedy', 85.00),
    (3, 'Drama', 89.50),
    (4, 'Thriller', 78.00);


-- Q8. Update the popularity score of Action from 92.50 to 95.00.
UPDATE practice_genres
SET popularity_score = 95.00
WHERE genre_name = 'Action';


-- Q9. Delete the Comedy genre from the practice table.
DELETE FROM practice_genres
WHERE genre_name = 'Comedy';


-- Q10. Add a new column named created_at to the practice table.
ALTER TABLE practice_genres
ADD COLUMN created_at DATE;


-- Q11. Modify the genre_name column to allow up to 80 characters.
ALTER TABLE practice_genres
MODIFY genre_name VARCHAR(80) NOT NULL;


-- Q12. Rename the popularity_score column to popularity.
ALTER TABLE practice_genres
RENAME COLUMN popularity_score TO popularity;


-- Q13. Increase the popularity of Action to 99,
-- but undo the change using a transaction.
START TRANSACTION;

UPDATE practice_genres
SET popularity = 99.00
WHERE genre_name = 'Action';

ROLLBACK;


-- Q14. Remove all records from practice_genres without deleting the table.
TRUNCATE TABLE practice_genres;


-- Q15. Delete the practice_genres table completely.
DROP TABLE practice_genres;


/*
===============================================================================
END OF LEVEL 01
===============================================================================
*/
