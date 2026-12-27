# 🎬 Movie Rating & Analytics System (MySQL 8.0)

[![MySQL](https://img.shields.io/badge/MySQL-8.0+-4479A1?style=flat&logo=mysql&logoColor=white)](https://www.mysql.com/) [![Normalization](https://img.shields.io/badge/Schema-3NF%20Normalized-2EA44F?style=flat)](#%EF%B8%8F-database-architecture--schema) [![Queries](https://img.shields.io/badge/SQL%20Queries-70%20Solved-blue?style=flat)](#-sql-query-bank-70-questions--solutions)

An end-to-end relational database and SQL analytics portfolio project engineered in **MySQL 8.0**. Designed to model a real-world film catalog and user-rating platform, this repository demonstrates normalized schema design ($3\text{NF}$), referential integrity, constraint enforcement, and **70 progressive SQL queries** spanning DDL/DML fundamentals, scalar functions, multi-table joins, and analytical reporting.

---

## 📑 Table of Contents

* [Key Analytical Insights (From Sample Dataset)](#-key-analytical-insights-from-sample-dataset)
* [Database Architecture & Schema](#%EF%B8%8F-database-architecture--schema)
* [Repository Structure](#-repository-structure)
* [Quick Start & Setup](#-quick-start--setup)
* [SQL Query Bank (70 Questions & Solutions)](#-sql-query-bank-70-questions--solutions)
  * [Level 01: Database & Table Fundamentals (15 Queries)](#level-01-database--table-fundamentals-15-queries)
  * [Level 02: Filtering, Sorting & Functions (20 Queries)](#level-02-filtering-sorting--functions-20-queries)
  * [Level 03: Joins & Relationships (15 Queries)](#level-03-joins--relationships-15-queries)
  * [Level 04: Aggregations & Data Analysis (20 Queries)](#level-04-aggregations--data-analysis-20-queries)
* [Author](#-author)

---

## 📊 Key Analytical Insights (From Sample Dataset)

Running the Level 04 analytical suite against the seeded dataset yields the following platform metrics:

* **Platform Engagement:** **100%** of registered users (`10 / 10`) have rated at least one movie (`30` total ratings), and **90%** (`9 / 10`) have written at least one review (`12` total reviews; user `priya` has rated 3 movies without leaving a written review).
* **Rating Distribution:** Overall platform average is **`8.75 / 10`**, skewed toward positive sentiment (`15` *Excellent* ratings $\ge 9.0$, `15` *Good* ratings between $7.0\text{–}8.9$, and `0` *Average/Poor* ratings).
* **Top-Rated Titles:** *Interstellar* (`9.33` avg across 3 ratings), *Coco* (`9.25`), and *Avengers: Endgame* (`9.25`) lead the catalog, while *The Lion King* holds a `9.50` score from a single rating.
* **Catalog Footprint:** **15 films** across **4 languages** (*English*, *Hindi*, *Korean*, *Japanese*) and **10 genres**, with *Drama* (`8` titles) and *Adventure* (`5` titles) representing the largest genre segments.

---

## 🗄️ Database Architecture & Schema

The `movie_ratings_db` database consists of **7 normalized tables** enforcing primary keys, unique composite constraints, check constraints, and cascading foreign keys (`ON DELETE CASCADE`).

```text
+---------------+       +-----------------+       +---------------+
|     users     |       |     ratings     |       |    movies     |
+---------------+       +-----------------+       +---------------+
| PK user_id    |<------| FK user_id      |   +-->| PK movie_id   |
|    username   |       | FK movie_id     |---+   |    title      |
|    email      |       | PK rating_id    |   |   |    release_yr |
|    birth_date |       |    rating (1-10)|   |   |    duration   |
|    city       |       |    rated_at     |   |   |    language   |
|    joined_at  |       +-----------------+   |   |    description|
+---------------+                             |   +---------------+
       |  |                                   |          |
       |  |             +-----------------+   |          |
       |  +------------>|     reviews     |   |          |
       |                +-----------------+   |          |
       |                | PK review_id    |   |          |
       |                | FK user_id      |   |          |
       |                | FK movie_id     |---+          |
       |                |    review_text  |   |          |
       |                |    review_date  |   |          |
       |                +-----------------+   |          |
       |                                      |          |
       |                +-----------------+   |          |
       +--------------->|    watchlist    |   |          |
                        +-----------------+   |          |
                        | PK watchlist_id |   |          |
                        | FK user_id      |   |          |
                        | FK movie_id     |---+          |
                        |    added_at     |              |
                        +-----------------+              |
                                                         |
                        +-----------------+              |
                        |  movie_genres   |<-------------+
                        +-----------------+
                        | PK,FK movie_id  |       +---------------+
                        | PK,FK genre_id  |------>|    genres     |
                        +-----------------+       +---------------+
                                                  | PK genre_id   |
                                                  |    genre_name |
                                                  +---------------+
```

### Schema & Seed Data Specification

| Table | Seed Rows | Constraints & Engineering Notes |
| :--- | :---: | :--- |
| **`users`** | 10 | `UNIQUE` on `username` and `email`; defaults `joined_at` to `CURRENT_DATE`. Includes intentional `NULL` cities (`kabir`, `isha`) to test `IS NULL` filtering. |
| **`movies`** | 15 | Enforces `CHECK (duration_minutes > 0)`. Includes intentional `NULL` descriptions (*Love Actually*, *Your Name*) for null-handling exercises. |
| **`genres`** | 10 | `UNIQUE` lookup table (`Action`, `Comedy`, `Drama`, `Thriller`, `Romance`, `Science Fiction`, `Adventure`, `Animation`, `Fantasy`, `Mystery`). |
| **`movie_genres`** | 37 | Junction table resolving the many-to-many relationship between `movies` and `genres` via composite PK `(movie_id, genre_id)`. |
| **`ratings`** | 30 | `DECIMAL(3,1)` with `CHECK (rating BETWEEN 1 AND 10)` and `UNIQUE (user_id, movie_id)` preventing duplicate ratings per user-movie pair. |
| **`reviews`** | 12 | Text reviews linked to `users` and `movies` with `UNIQUE (user_id, movie_id)`. |
| **`watchlist`** | 20 | User watch-later queue enforcing `UNIQUE (user_id, movie_id)`. |

---

## 📂 Repository Structure

```text
Movie-Rating-System-In-MySQL/
├── create_database.sql          # Step 1: Creates and selects movie_ratings_db
├── create_tables.sql            # Step 2: Builds all 7 tables with keys & constraints
├── insert_values_table.sql      # Step 3: Seeds sample dataset (required for Levels 2–4)
├── test_insertion_tables.sql    # Step 4: Verification queries to validate table population
├── level_1.sql                  # DDL, DML & Transaction fundamentals (15 queries)
├── level_2.sql                  # Filtering, sorting, NULLs & scalar functions (20 queries)
├── level_3.sql                  # Inner, outer, multi-table & self joins (15 queries)
├── level_4.sql                  # Aggregations, CASE logic & analytical KPIs (20 queries)
└── README.md                    # Project documentation & full query reference
```

---

## 🚀 Quick Start & Setup

Execute the setup scripts sequentially in **MySQL 8.0+** (MySQL CLI, MySQL Workbench, or DBeaver) before running any query level:

```sql
-- 1. Create and select the database
SOURCE create_database.sql;

-- 2. Create the normalized tables and constraints
SOURCE create_tables.sql;

-- 3. Populate sample data (prerequisite for Levels 2, 3, and 4)
SOURCE insert_values_table.sql;

-- 4. Verify all 7 tables loaded cleanly
SOURCE test_insertion_tables.sql;
```

---

## 📚 SQL Query Bank (70 Questions & Solutions)

Expand any level below to browse all questions and their corresponding MySQL solutions.

---

### Level 01: Database & Table Fundamentals (15 Queries)

**Concepts Covered:** `CREATE DATABASE`, `USE`, `SHOW`, `DESCRIBE`, `CREATE TABLE`, `INSERT`, `UPDATE`, `DELETE`, `ALTER TABLE`, `TRUNCATE`, `DROP`, and `START TRANSACTION` / `ROLLBACK`.

<details> <summary><strong>Click to expand Level 01 Questions & Answers (Q1–Q15)</strong></summary>

#### Q1. Display all databases available on your MySQL server.

```sql
SHOW DATABASES;
```

#### Q2. Select the Movie Ratings database for use.

```sql
USE movie_ratings_db;
```

#### Q3. Display all tables inside the selected database.

```sql
SHOW TABLES;
```

#### Q4. Display the structure of the `movies` table.

```sql
DESCRIBE movies;
```

#### Q5. Create a temporary table named `practice_genres` with `genre_id`, `genre_name`, and `popularity_score`.

```sql
CREATE TABLE IF NOT EXISTS practice_genres (
    genre_id INT PRIMARY KEY,
    genre_name VARCHAR(50) NOT NULL UNIQUE,
    popularity_score DECIMAL(5,2)
);
```

#### Q6. Insert one genre into the `practice_genres` table.

```sql
INSERT INTO practice_genres (
    genre_id,
    genre_name,
    popularity_score
)
VALUES (1, 'Action', 92.50);
```

#### Q7. Insert three additional genres in a single SQL statement.

```sql
INSERT INTO practice_genres (
    genre_id,
    genre_name,
    popularity_score
)
VALUES
    (2, 'Comedy', 85.00),
    (3, 'Drama', 89.50),
    (4, 'Thriller', 78.00);
```

#### Q8. Update the popularity score of `Action` from `92.50` to `95.00`.

```sql
UPDATE practice_genres
SET popularity_score = 95.00
WHERE genre_name = 'Action';
```

#### Q9. Delete the `Comedy` genre from the practice table.

```sql
DELETE FROM practice_genres
WHERE genre_name = 'Comedy';
```

#### Q10. Add a new column named `created_at` to the practice table.

```sql
ALTER TABLE practice_genres
ADD COLUMN created_at DATE;
```

#### Q11. Modify the `genre_name` column to allow up to 80 characters.

```sql
ALTER TABLE practice_genres
MODIFY genre_name VARCHAR(80) NOT NULL;
```

#### Q12. Rename the `popularity_score` column to `popularity`.

```sql
ALTER TABLE practice_genres
RENAME COLUMN popularity_score TO popularity;
```

#### Q13. Increase the popularity of `Action` to `99`, then undo the change using a transaction.

```sql
START TRANSACTION;

UPDATE practice_genres
SET popularity = 99.00
WHERE genre_name = 'Action';

ROLLBACK;
```

#### Q14. Remove all records from `practice_genres` without deleting the table itself.

```sql
TRUNCATE TABLE practice_genres;
```

#### Q15. Delete the temporary `practice_genres` table completely.

```sql
DROP TABLE practice_genres;
```

</details>

---

### Level 02: Filtering, Sorting & Functions (20 Queries)

**Concepts Covered:** `SELECT`, `DISTINCT`, `WHERE`, `BETWEEN`, `IN`, logical operators (`AND`, `OR`, `NOT`), `LIKE`, `ORDER BY`, `LIMIT`, `IS NULL`, aliases, `UPPER`, `LENGTH`, `YEAR(CURDATE())`, and `ROUND`.

<details> <summary><strong>Click to expand Level 02 Questions & Answers (Q1–Q20)</strong></summary>

#### Q1. Display all movies.

```sql
SELECT *
FROM movies;
```

#### Q2. Display only movie titles and their release years.

```sql
SELECT
    title,
    release_year
FROM movies;
```

#### Q3. Display all unique movie languages.

```sql
SELECT DISTINCT
    language
FROM movies;
```

#### Q4. Display all movies released after 2015.

```sql
SELECT *
FROM movies
WHERE release_year > 2015;
```

#### Q5. Find movies released between 2000 and 2020.

```sql
SELECT *
FROM movies
WHERE release_year BETWEEN 2000 AND 2020;
```

#### Q6. Find movies that are either in English or Hindi.

```sql
SELECT *
FROM movies
WHERE language IN ('English', 'Hindi');
```

#### Q7. Find movies that are not in English.

```sql
SELECT *
FROM movies
WHERE language != 'English';
```

#### Q8. Find movies with a duration greater than 120 minutes and released after 2010.

```sql
SELECT *
FROM movies
WHERE duration_minutes > 120
  AND release_year > 2010;
```

#### Q9. Find movies that are either shorter than 100 minutes or longer than 180 minutes.

```sql
SELECT *
FROM movies
WHERE duration_minutes < 100
   OR duration_minutes > 180;
```

#### Q10. Find movies whose titles contain the word `'Love'`.

```sql
SELECT *
FROM movies
WHERE title LIKE '%Love%';
```

#### Q11. Display all movies sorted by release year, newest first.

```sql
SELECT *
FROM movies
ORDER BY release_year DESC;
```

#### Q12. Display the 10 longest movies.

```sql
SELECT *
FROM movies
ORDER BY duration_minutes DESC
LIMIT 10;
```

#### Q13. Display the five most recently joined users.

```sql
SELECT *
FROM users
ORDER BY joined_at DESC
LIMIT 5;
```

#### Q14. Find users who haven't provided their city.

```sql
SELECT *
FROM users
WHERE city IS NULL;
```

#### Q15. Find movies that have no description.

```sql
SELECT *
FROM movies
WHERE description IS NULL;
```

#### Q16. Display movie titles and durations with readable column aliases.

```sql
SELECT
    title AS movie_title,
    duration_minutes AS movie_duration
FROM movies;
```

#### Q17. Display all movie titles in uppercase.

```sql
SELECT
    UPPER(title) AS movie_title
FROM movies;
```

#### Q18. Display the length of every movie title.

```sql
SELECT
    title,
    LENGTH(title) AS title_length
FROM movies;
```

#### Q19. Display each movie's release year and calculate its age in years.

```sql
SELECT
    title,
    release_year,
    YEAR(CURDATE()) - release_year AS movie_age_years
FROM movies;
```

#### Q20. Display each rating with its value rounded to the nearest whole number.

```sql
SELECT
    rating_id,
    user_id,
    movie_id,
    rating,
    ROUND(rating) AS rounded_rating
FROM ratings;
```

</details>

---

### Level 03: Joins & Relationships (15 Queries)

**Concepts Covered:** `INNER JOIN`, `LEFT JOIN`, junction-table traversal, `SELF JOIN` (`m1.movie_id < m2.movie_id`), unmatched-record filtering (`IS NULL`), and multi-column `ON` predicates.

<details> <summary><strong>Click to expand Level 03 Questions & Answers (Q1–Q15)</strong></summary>

#### Q1. Display every movie along with its ratings.

```sql
SELECT
    m.title,
    r.rating
FROM movies m
INNER JOIN ratings r
    ON m.movie_id = r.movie_id;
```

#### Q2. Display usernames and the movies they have rated.

```sql
SELECT
    u.username,
    m.title
FROM users u
INNER JOIN ratings r
    ON u.user_id = r.user_id
INNER JOIN movies m
    ON r.movie_id = m.movie_id;
```

#### Q3. Display all movies and their ratings, including movies without ratings.

```sql
SELECT
    m.title,
    r.rating
FROM movies m
LEFT JOIN ratings r
    ON m.movie_id = r.movie_id;
```

#### Q4. Display all users and their reviews, including users who haven't written reviews.

```sql
SELECT
    u.username,
    r.review_text
FROM users u
LEFT JOIN reviews r
    ON u.user_id = r.user_id;
```

#### Q5. Display all movies and their associated genres.

```sql
SELECT
    m.title,
    g.genre_name
FROM movies m
INNER JOIN movie_genres mg
    ON m.movie_id = mg.movie_id
INNER JOIN genres g
    ON mg.genre_id = g.genre_id;
```

#### Q6. Display usernames, movie titles, and ratings for every rating.

```sql
SELECT
    u.username,
    m.title,
    r.rating
FROM users u
INNER JOIN ratings r
    ON u.user_id = r.user_id
INNER JOIN movies m
    ON r.movie_id = m.movie_id;
```

#### Q7. Display movie titles, genres, and their release years.

```sql
SELECT
    m.title,
    g.genre_name,
    m.release_year
FROM movies m
INNER JOIN movie_genres mg
    ON m.movie_id = mg.movie_id
INNER JOIN genres g
    ON mg.genre_id = g.genre_id;
```

#### Q8. Display usernames, movie titles, and review texts.

```sql
SELECT
    u.username,
    m.title,
    r.review_text
FROM users u
INNER JOIN reviews r
    ON u.user_id = r.user_id
INNER JOIN movies m
    ON r.movie_id = m.movie_id;
```

#### Q9. Display usernames and the movies they have added to their watchlists.

```sql
SELECT
    u.username,
    m.title
FROM users u
INNER JOIN watchlist w
    ON u.user_id = w.user_id
INNER JOIN movies m
    ON w.movie_id = m.movie_id;
```

#### Q10. Display all movies with their genres and average ratings.

```sql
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
```

#### Q11. Display all genres and their associated movies, including genres without movies.

```sql
SELECT
    g.genre_name,
    m.title
FROM genres g
LEFT JOIN movie_genres mg
    ON g.genre_id = mg.genre_id
LEFT JOIN movies m
    ON mg.movie_id = m.movie_id;
```

#### Q12. Find movies that have never received a rating.

```sql
SELECT
    m.title
FROM movies m
LEFT JOIN ratings r
    ON m.movie_id = r.movie_id
WHERE r.rating_id IS NULL;
```

#### Q13. Find users who have never written a review.

```sql
SELECT
    u.username
FROM users u
LEFT JOIN reviews r
    ON u.user_id = r.user_id
WHERE r.review_id IS NULL;
```

#### Q14. Find pairs of movies released in the same year.

```sql
SELECT
    m1.title AS movie_1,
    m2.title AS movie_2,
    m1.release_year
FROM movies m1
INNER JOIN movies m2
    ON m1.release_year = m2.release_year
   AND m1.movie_id < m2.movie_id;
```

#### Q15. Display users who have both rated and reviewed the same movie.

```sql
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
```

</details>

---

### Level 04: Aggregations & Data Analysis (20 Queries)

**Concepts Covered:** `COUNT`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING`, `CASE WHEN` sentiment bucketing, conditional aggregation, `NULLIF` safe division, and user-activity scoring.

<details> <summary><strong>Click to expand Level 04 Questions & Answers (Q1–Q20)</strong></summary>

#### Q1. Count the total number of movies.

```sql
SELECT
    COUNT(*) AS total_movies
FROM movies;
```

#### Q2. Find the average rating of all movies.

```sql
SELECT
    ROUND(AVG(rating), 2) AS average_rating
FROM ratings;
```

#### Q3. Find the highest and lowest rating given.

```sql
SELECT
    MAX(rating) AS highest_rating,
    MIN(rating) AS lowest_rating
FROM ratings;
```

#### Q4. Count how many ratings each movie has received.

```sql
SELECT
    movie_id,
    COUNT(*) AS total_ratings
FROM ratings
GROUP BY movie_id
ORDER BY total_ratings DESC;
```

#### Q5. Find the average rating for each movie.

```sql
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
```

#### Q6. Find movies that have received more than 5 ratings.

```sql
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
```

#### Q7. Find users who have rated more than 5 movies.

```sql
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
```

#### Q8. Find the average rating for each genre.

```sql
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
```

#### Q9. Find genres containing more than 5 movies.

```sql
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
```

#### Q10. Find the number of users from each city.

```sql
SELECT
    city,
    COUNT(*) AS total_users
FROM users
WHERE city IS NOT NULL
GROUP BY city
ORDER BY total_users DESC;
```

#### Q11. Categorize ratings as `Excellent`, `Good`, `Average`, or `Poor`.

```sql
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
```

#### Q12. Count how many ratings fall into each category.

```sql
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
```

#### Q13. Count excellent, good, average, and poor ratings separately.

```sql
SELECT
    COUNT(CASE WHEN rating >= 9 THEN 1 END) AS excellent,
    COUNT(CASE WHEN rating >= 7 AND rating < 9 THEN 1 END) AS good,
    COUNT(CASE WHEN rating >= 5 AND rating < 7 THEN 1 END) AS average,
    COUNT(CASE WHEN rating < 5 THEN 1 END) AS poor
FROM ratings;
```

#### Q14. Count how many users have written reviews and how many have not.

```sql
SELECT
    COUNT(DISTINCT u.user_id) AS total_users,
    COUNT(DISTINCT r.user_id) AS users_who_reviewed,
    COUNT(DISTINCT u.user_id) - COUNT(DISTINCT r.user_id) AS users_without_reviews
FROM users u
LEFT JOIN reviews r
    ON u.user_id = r.user_id;
```

#### Q15. Find the percentage of users who have rated at least one movie.

```sql
SELECT
    ROUND(
        COUNT(DISTINCT r.user_id) * 100.0 /
        NULLIF(COUNT(DISTINCT u.user_id), 0),
        2
    ) AS percentage_of_active_users
FROM users u
LEFT JOIN ratings r
    ON u.user_id = r.user_id;
```

#### Q16. Find the average rating for movies released in each year.

```sql
SELECT
    m.release_year,
    ROUND(AVG(r.rating), 2) AS average_rating,
    COUNT(r.rating_id) AS total_ratings
FROM movies m
INNER JOIN ratings r
    ON m.movie_id = r.movie_id
GROUP BY m.release_year
ORDER BY m.release_year;
```

#### Q17. Find the year with the highest average movie rating.

```sql
SELECT
    m.release_year,
    ROUND(AVG(r.rating), 2) AS average_rating
FROM movies m
INNER JOIN ratings r
    ON m.movie_id = r.movie_id
GROUP BY m.release_year
ORDER BY average_rating DESC
LIMIT 1;
```

#### Q18. Find the most active users based on ratings and reviews combined.

```sql
SELECT
    u.user_id,
    u.username,
    COUNT(DISTINCT r.rating_id) AS total_ratings,
    COUNT(DISTINCT rv.review_id) AS total_reviews,
    COUNT(DISTINCT r.rating_id) + COUNT(DISTINCT rv.review_id) AS total_activity
FROM users u
LEFT JOIN ratings r
    ON u.user_id = r.user_id
LEFT JOIN reviews rv
    ON u.user_id = rv.user_id
GROUP BY
    u.user_id,
    u.username
ORDER BY total_activity DESC;
```

#### Q19. Find movies whose average rating is above 8.

```sql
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
```

#### Q20. Find highly rated movies that have received fewer than 5 ratings.

```sql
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
```

</details>

---

## 👤 Author

**Utkarsh Saxena** — [@utkarsh-saxena-in](https://github.com/utkarsh-saxena-in)
