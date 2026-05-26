USE moviedb;

-- Directors
INSERT INTO directors (name, country) VALUES
    ('Christopher Nolan',   'UK'),
    ('Quentin Tarantino',   'USA'),
    ('Martin Scorsese',     'USA'),
    ('David Fincher',       'USA'),
    ('Steven Spielberg',    'USA'),
    ('Denis Villeneuve',    'Canada'),
    ('Ridley Scott',        'UK'),
    ('James Cameron',       'Canada'),
    ('Peter Jackson',       'New Zealand'),
    ('Wes Anderson',        'USA');

-- Movies
INSERT INTO movies (title, year, genre, rating, duration, director_id) VALUES
    ('Inception',                   2010, 'Sci-Fi',    8.8, 148, 1),
    ('The Dark Knight',             2008, 'Action',    9.0, 152, 1),
    ('Interstellar',                2014, 'Sci-Fi',    8.6, 169, 1),
    ('Pulp Fiction',                1994, 'Crime',     8.9, 154, 2),
    ('Django Unchained',            2012, 'Western',   8.4, 165, 2),
    ('Goodfellas',                  1990, 'Crime',     8.7, 145, 3),
    ('The Wolf of Wall Street',     2013, 'Drama',     8.2, 180, 3),
    ('Fight Club',                  1999, 'Drama',     8.8, 139, 4),
    ('Gone Girl',                   2014, 'Thriller',  7.8, 149, 4),
    ('Schindlers List',             1993, 'Drama',     9.0, 195, 5),
    ('Jurassic Park',               1993, 'Adventure', 8.1, 127, 5),
    ('Blade Runner 2049',           2017, 'Sci-Fi',    8.0, 164, 6),
    ('Arrival',                     2016, 'Sci-Fi',    7.9, 116, 6),
    ('Gladiator',                   2000, 'Action',    8.5, 155, 7),
    ('The Martian',                 2015, 'Sci-Fi',    8.0, 144, 7),
    ('Titanic',                     1997, 'Romance',   7.9, 194, 8),
    ('Avatar',                      2009, 'Sci-Fi',    7.9, 162, 8),
    ('The Lord of the Rings: FOTR', 2001, 'Fantasy',   8.8, 178, 9),
    ('The Grand Budapest Hotel',    2014, 'Comedy',    8.1,  99, 10),
    ('The Revenant',                2015, 'Adventure', 8.0, 156, NULL);

-- Actors
INSERT INTO actors (name, country) VALUES
    ('Leonardo DiCaprio',   'USA'),
    ('Christian Bale',      'UK'),
    ('Brad Pitt',           'USA'),
    ('Joaquin Phoenix',     'USA'),
    ('Tom Hanks',           'USA'),
    ('Matt Damon',          'USA'),
    ('Ryan Gosling',        'Canada'),
    ('Cate Blanchett',      'Australia'),
    ('Natalie Portman',     'USA'),
    ('Morgan Freeman',      'USA'),
    ('Samuel L. Jackson',   'USA'),
    ('Robert De Niro',      'USA');

-- Movie Cast
INSERT INTO movie_cast (movie_id, actor_id, role) VALUES
    (1,  1,  'Dom Cobb'),
    (2,  2,  'Bruce Wayne / Batman'),
    (3,  1,  'Cooper'),
    (4,  3,  'Vincent Vega'),
    (4,  11, 'Jules Winnfield'),
    (5,  1,  'Django'),
    (5,  11, 'Stephen'),
    (6,  12, 'Henry Hill'),
    (7,  1,  'Jordan Belfort'),
    (8,  3,  'Tyler Durden'),
    (9,  8,  'Amy Dunne'),
    (10, 5,  'Oskar Schindler'),
    (11, 5,  'Dr. Alan Grant'),
    (12, 7,  'K'),
    (13, 7,  'Louise Banks'),
    (14, 4,  'Maximus'),
    (15, 6,  'Mark Watney'),
    (16, 1,  'Jack Dawson'),
    (18, 10, 'Narrator'),
    (20, 1,  'Hugh Glass');
