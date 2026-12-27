-- BEFORE WRITING QUERY FOR Level 2, RUN THESE SCRIPTS TO GET A PROPER DATASET TO OPERATE ON--


-- I ASKED THESE EXAMPLE DATA TO INSERT INTO TABLES FROM CHATGPT BTW --


INSERT INTO users
(user_id, username, email, birth_date, city, joined_at)
VALUES
(1, 'utkarsh', 'utkarsh@example.com', '2007-04-12', 'Delhi', '2025-01-10'),
(2, 'rahul', 'rahul@example.com', '2006-08-21', 'Mumbai', '2025-02-15'),
(3, 'priya', 'priya@example.com', '2007-01-05', 'Bangalore', '2025-03-20'),
(4, 'arjun', 'arjun@example.com', '2005-11-11', 'Pune', '2025-04-12'),
(5, 'sneha', 'sneha@example.com', '2006-06-18', 'Hyderabad', '2025-05-05'),
(6, 'kabir', 'kabir@example.com', '2007-09-09', NULL, '2025-06-10'),
(7, 'ananya', 'ananya@example.com', '2006-02-14', 'Chennai', '2025-07-22'),
(8, 'rohan', 'rohan@example.com', '2005-12-25', 'Delhi', '2025-08-18'),
(9, 'isha', 'isha@example.com', '2007-07-30', NULL, '2025-09-01'),
(10, 'dev', 'dev@example.com', '2006-03-03', 'Jaipur', '2025-10-15');



INSERT INTO movies
(movie_id, title, release_year, duration_minutes, language, description)
VALUES
(1, 'Inception', 2010, 148, 'English', 'A science fiction thriller about dreams.'),
(2, 'Interstellar', 2014, 169, 'English', 'A journey through space and time.'),
(3, 'The Dark Knight', 2008, 152, 'English', 'A superhero crime thriller.'),
(4, '3 Idiots', 2009, 170, 'Hindi', 'A comedy-drama about college life.'),
(5, 'Dangal', 2016, 161, 'Hindi', 'A sports drama about wrestling.'),
(6, 'Jawan', 2023, 169, 'Hindi', 'An action thriller.'),
(7, 'The Matrix', 1999, 136, 'English', 'A science fiction action film.'),
(8, 'Titanic', 1997, 195, 'English', 'A romantic disaster drama.'),
(9, 'Coco', 2017, 105, 'English', 'An animated musical adventure.'),
(10, 'Parasite', 2019, 132, 'Korean', 'A dark social thriller.'),
(11, 'The Lion King', 1994, 88, 'English', 'An animated family drama.'),
(12, 'Love Actually', 2003, 135, 'English', NULL),
(13, 'Drishyam', 2015, 163, 'Hindi', 'A suspense thriller.'),
(14, 'Avengers: Endgame', 2019, 181, 'English', 'A superhero ensemble film.'),
(15, 'Your Name', 2016, 107, 'Japanese', NULL);



INSERT INTO genres (genre_id, genre_name)
VALUES
(1, 'Action'),
(2, 'Comedy'),
(3, 'Drama'),
(4, 'Thriller'),
(5, 'Romance'),
(6, 'Science Fiction'),
(7, 'Adventure'),
(8, 'Animation'),
(9, 'Fantasy'),
(10, 'Mystery');



INSERT INTO movie_genres (movie_id, genre_id)
VALUES
(1, 6), (1, 4),
(2, 6), (2, 7), (2, 3),
(3, 1), (3, 4), (3, 3),
(4, 2), (4, 3),
(5, 3), (5, 7),
(6, 1), (6, 4),
(7, 6), (7, 1),
(8, 5), (8, 3),
(9, 8), (9, 7), (9, 3),
(10, 4), (10, 3), (10, 10),
(11, 8), (11, 7), (11, 3),
(12, 5), (12, 2),
(13, 4), (13, 10),
(14, 1), (14, 7), (14, 6),
(15, 5), (15, 8), (15, 9);



INSERT INTO ratings
(rating_id, user_id, movie_id, rating, rated_at)
VALUES
(1, 1, 1, 9.0, '2025-01-15'),
(2, 1, 2, 9.5, '2025-01-16'),
(3, 1, 3, 8.5, '2025-01-17'),
(4, 1, 4, 9.0, '2025-01-18'),
(5, 2, 1, 8.5, '2025-02-20'),
(6, 2, 5, 9.0, '2025-02-21'),
(7, 2, 6, 7.5, '2025-02-22'),
(8, 3, 2, 10.0, '2025-03-25'),
(9, 3, 4, 8.5, '2025-03-26'),
(10, 3, 9, 9.5, '2025-03-27'),
(11, 4, 3, 9.5, '2025-04-15'),
(12, 4, 7, 9.0, '2025-04-16'),
(13, 4, 10, 8.5, '2025-04-17'),
(14, 5, 5, 9.5, '2025-05-10'),
(15, 5, 8, 8.0, '2025-05-11'),
(16, 5, 12, 7.5, '2025-05-12'),
(17, 6, 1, 7.0, '2025-06-15'),
(18, 6, 6, 8.5, '2025-06-16'),
(19, 6, 13, 9.0, '2025-06-17'),
(20, 7, 9, 9.0, '2025-07-25'),
(21, 7, 11, 9.5, '2025-07-26'),
(22, 7, 15, 9.0, '2025-07-27'),
(23, 8, 2, 8.5, '2025-08-20'),
(24, 8, 8, 9.5, '2025-08-21'),
(25, 8, 14, 9.0, '2025-08-22'),
(26, 9, 10, 9.5, '2025-09-05'),
(27, 9, 13, 8.5, '2025-09-06'),
(28, 10, 3, 8.0, '2025-10-20'),
(29, 10, 14, 9.5, '2025-10-21'),
(30, 10, 15, 8.5, '2025-10-22');



INSERT INTO reviews
(review_id, user_id, movie_id, review_text, review_date)
VALUES
(1, 1, 1, 'Brilliant storytelling and mind-bending concepts.', '2025-01-15'),
(2, 1, 2, 'One of the most emotional science fiction films.', '2025-01-16'),
(3, 2, 5, 'An inspiring sports drama.', '2025-02-21'),
(4, 2, 6, 'Entertaining action sequences.', '2025-02-22'),
(5, 3, 9, 'Beautiful animation and wonderful music.', '2025-03-27'),
(6, 4, 3, 'Excellent performances and storytelling.', '2025-04-15'),
(7, 5, 8, 'A memorable romantic drama.', '2025-05-11'),
(8, 6, 13, 'A clever and suspenseful story.', '2025-06-17'),
(9, 7, 11, 'A timeless animated classic.', '2025-07-26'),
(10, 8, 14, 'An epic superhero experience.', '2025-08-22'),
(11, 9, 10, 'An interesting social thriller.', '2025-09-05'),
(12, 10, 15, 'A beautiful animated story.', '2025-10-22');



INSERT INTO watchlist
(watchlist_id, user_id, movie_id, added_at)
VALUES
(1, 1, 5, '2025-01-20'),
(2, 1, 8, '2025-01-21'),
(3, 2, 2, '2025-02-25'),
(4, 2, 9, '2025-02-26'),
(5, 3, 1, '2025-03-28'),
(6, 3, 14, '2025-03-29'),
(7, 4, 4, '2025-04-20'),
(8, 4, 15, '2025-04-21'),
(9, 5, 1, '2025-05-15'),
(10, 5, 10, '2025-05-16'),
(11, 6, 3, '2025-06-20'),
(12, 6, 8, '2025-06-21'),
(13, 7, 2, '2025-07-30'),
(14, 7, 13, '2025-07-31'),
(15, 8, 5, '2025-08-25'),
(16, 8, 9, '2025-08-26'),
(17, 9, 6, '2025-09-10'),
(18, 9, 11, '2025-09-11'),
(19, 10, 4, '2025-10-25'),
(20, 10, 12, '2025-10-26');