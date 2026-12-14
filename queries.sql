SELECT * FROM games;

SELECT * FROM genres;

SELECT * FROM publishers;

SELECT title, release_year FROM games;

SELECT title, release_year FROM games
ORDER BY release_year;

SELECT title, release_year FROM games
ORDER BY release_year DESC;

SELECT title, release_year FROM games
WHERE release_year >= 2020
ORDER BY release_year DESC;

SELECT title, rating FROM games
ORDER BY rating DESC
LIMIT 5;

SELECT title, release_year, rating FROM games
ORDER BY rating DESC
LIMIT 5;

SELECT title, release_year, rating FROM games
WHERE title LIKE '%Grand Theft Auto%';

SELECT title, release_year, rating FROM games
WHERE title LIKE '%Grand Theft Auto%'
ORDER BY release_year DESC;

SELECT title, release_year, rating FROM games
WHERE title LIKE '%Grand Theft Auto%'
ORDER BY release_year;

SELECT games.title, games.release_year, games.rating, genres.name FROM games
JOIN genres
ON games.genre_id = genres.id
WHERE title LIKE '%Grand Theft Auto%'
ORDER BY release_year;

SELECT games.title, games.release_year, games.rating, genres.name, publishers.name FROM games
JOIN genres
ON games.genre_id = genres.id
JOIN publishers
ON games.publisher_id = publishers.id;
