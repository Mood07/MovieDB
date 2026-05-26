-- ============================================================
-- MovieDB — Database Schema
-- ============================================================

CREATE DATABASE IF NOT EXISTS moviedb;
USE moviedb;

DROP TABLE IF EXISTS movie_cast;
DROP TABLE IF EXISTS movies;
DROP TABLE IF EXISTS directors;
DROP TABLE IF EXISTS actors;

CREATE TABLE directors (
    id      INT PRIMARY KEY AUTO_INCREMENT,
    name    VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);

CREATE TABLE movies (
    id          INT PRIMARY KEY AUTO_INCREMENT,
    title       VARCHAR(150) NOT NULL,
    year        YEAR NOT NULL,
    genre       VARCHAR(50),
    rating      DECIMAL(3,1) CHECK (rating BETWEEN 0 AND 10),
    duration    INT COMMENT 'Duration in minutes',
    director_id INT,
    FOREIGN KEY (director_id) REFERENCES directors(id) ON DELETE SET NULL
);

CREATE TABLE actors (
    id      INT PRIMARY KEY AUTO_INCREMENT,
    name    VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);

CREATE TABLE movie_cast (
    movie_id INT,
    actor_id INT,
    role     VARCHAR(100),
    PRIMARY KEY (movie_id, actor_id),
    FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE CASCADE,
    FOREIGN KEY (actor_id) REFERENCES actors(id) ON DELETE CASCADE
);
