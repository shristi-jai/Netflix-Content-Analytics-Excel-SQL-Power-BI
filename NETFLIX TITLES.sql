-- Query 1: How many Movies and TV Shows are there?
SELECT type_, COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY type_
ORDER BY total_titles DESC;


-- Query 2: Which rating is the most common for each content type?
SELECT type_, rating,
    COUNT(*) AS total_titles,
    RANK() OVER (
        PARTITION BY type_
        ORDER BY COUNT(*) DESC
    ) AS rating_rank
FROM netflix_titles
WHERE rating IS NOT NULL
GROUP BY type_, rating
ORDER BY rating_rank, type_;


-- Query 3: Which are the top 5 ratings for movies released in 2020?
SELECT rating,
    COUNT(*) AS total_movies
FROM netflix_titles
WHERE type_ = 'Movie'
  AND release_year = 2020
  AND rating IS NOT NULL
GROUP BY rating
ORDER BY total_movies DESC
LIMIT 5;


-- Query 4: Which 5 countries have the most content?
SELECT country,COUNT(*) AS total_titles
FROM netflix_titles
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_titles DESC
LIMIT 5;


-- Query 5: Which is the longest movie?
SELECT title, duration
FROM netflix_titles
WHERE type_ = 'Movie'
  AND duration LIKE '%min'
ORDER BY SPLIT_PART(duration, ' ', 1)::INT DESC
LIMIT 1;


-- Query 6: How many titles have no director listed, by content type?
SELECT type_,
    COUNT(*) AS missing_director
FROM netflix_titles
WHERE director IS NULL
GROUP BY type_
ORDER BY missing_director DESC;

-- Query 7: Which are the top 5 TV Shows with the most seasons?
SELECT title, duration, release_year
FROM netflix_titles
WHERE type_ = 'TV Show'
  AND duration LIKE '%Season%'
ORDER BY SPLIT_PART(duration, ' ', 1)::INT DESC
LIMIT 5;

-- Query 8: Which are the top 10 content categories?
SELECT listed_in,
    COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY listed_in
ORDER BY total_titles DESC
LIMIT 10;


-- Query 9: Show 10 movies released in 2021 with their directors
SELECT title, director
FROM netflix_titles
WHERE type_ = 'Movie'
  AND release_year = 2021
  AND director IS NOT NULL
ORDER BY title
LIMIT 10;


-- Query 10: Who are the top 10 movie directors in India?
SELECT director,
    COUNT(*) AS total_movies
FROM netflix_titles
WHERE type_ = 'Movie'
  AND country LIKE '%India%'
  AND director IS NOT NULL
GROUP BY director
ORDER BY total_movies DESC
LIMIT 10;