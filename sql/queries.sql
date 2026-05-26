USE moviedb;

-- ============================================================
-- MovieDB — Example Queries
-- ============================================================

-- 1. All movies sorted by rating
SELECT title, year, genre, rating
FROM movies
ORDER BY rating DESC;

-- 2. Movies with rating above 8.5
SELECT title, rating, genre
FROM movies
WHERE rating > 8.5
ORDER BY rating DESC;

-- 3. Movies by genre count
SELECT genre, COUNT(*) AS total
FROM movies
GROUP BY genre
ORDER BY total DESC;

-- 4. Average rating per director
SELECT d.name AS director, ROUND(AVG(m.rating), 2) AS avg_rating, COUNT(*) AS movies
FROM movies m
JOIN directors d ON m.director_id = d.id
GROUP BY d.id
ORDER BY avg_rating DESC;

-- 5. Movies and their directors
SELECT m.title, m.year, m.rating, d.name AS director
FROM movies m
LEFT JOIN directors d ON m.director_id = d.id
ORDER BY m.year DESC;

-- 6. Cast of a specific movie
SELECT m.title, a.name AS actor, mc.role
FROM movie_cast mc
JOIN movies m ON mc.movie_id = m.id
JOIN actors a ON mc.actor_id = a.id
WHERE m.title = 'Pulp Fiction';

-- 7. Most cast actors
SELECT a.name, COUNT(*) AS appearances
FROM movie_cast mc
JOIN actors a ON mc.actor_id = a.id
GROUP BY a.id
ORDER BY appearances DESC
LIMIT 5;

-- 8. Longest movies
SELECT title, duration, genre
FROM movies
ORDER BY duration DESC
LIMIT 5;

-- 9. Movies from the 2010s
SELECT title, year, rating
FROM movies
WHERE year BETWEEN 2010 AND 2019
ORDER BY year;

-- 10. Directors with more than 1 movie
SELECT d.name, COUNT(*) AS movie_count
FROM movies m
JOIN directors d ON m.director_id = d.id
GROUP BY d.id
HAVING movie_count > 1
ORDER BY movie_count DESC;
