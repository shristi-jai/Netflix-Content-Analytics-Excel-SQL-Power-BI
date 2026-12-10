SELECT COUNT(*)
FROM netflix_titles;


-- Query 1: Netflix Content Overview
SELECT
    show_id, title, type_, director,
    country, release_year, rating,
    duration
FROM netflix_titles
ORDER BY release_year DESC
LIMIT 20;


-- Query 2: Movies Released After 2015
SELECT
    show_id, title, director,
    country, release_year,
    rating, duration
FROM netflix_titles
WHERE type_ = 'Movie'
AND release_year > 2015
ORDER BY release_year DESC;


-- Query 3: Movies vs TV Shows Analysis
SELECT
    type_,
    COUNT(*) AS total_titles,
    MIN(release_year) AS oldest_release_year,
    MAX(release_year) AS latest_release_year
FROM netflix_titles
GROUP BY type_
ORDER BY total_titles DESC;


-- Query 4: Top 10 Years with Highest Netflix Content
SELECT
    release_year,
    COUNT(*) AS total_titles,
    MIN(title) AS sample_title
FROM netflix_titles
WHERE release_year IS NOT NULL
GROUP BY release_year
HAVING COUNT(*) > 100
ORDER BY total_titles DESC
LIMIT 10;


-- Query 5: Netflix Content Rating Analysis
SELECT
    rating, type_,
    COUNT(*) AS total_titles,
    MIN(release_year) AS oldest_release_year,
    MAX(release_year) AS latest_release_year
FROM netflix_titles
WHERE rating IS NOT NULL
GROUP BY rating, type_
ORDER BY total_titles DESC;


-- Query 6: Top 10 Netflix Content Categories
SELECT
    listed_in,
    COUNT(*) AS total_titles,
    MIN(release_year) AS oldest_release_year,
    MAX(release_year) AS latest_release_year
FROM netflix_titles
WHERE listed_in IS NOT NULL
GROUP BY listed_in
ORDER BY total_titles DESC
LIMIT 10;


-- Query 7: Netflix Content Classification Using CASE
SELECT
    title, type_, release_year,
    rating, duration,
    CASE
        WHEN type_ = 'Movie' THEN 'Film Content'
        WHEN type_ = 'TV Show' THEN 'Series Content'
        ELSE 'Other Content'
    END AS content_category
FROM netflix_titles
ORDER BY release_year DESC
LIMIT 30;


-- Query 8: Netflix Content Ranking by Release Year
SELECT
    release_year,
    COUNT(*) AS total_titles,
    RANK() OVER (
        ORDER BY COUNT(*) DESC
    ) AS content_rank
FROM netflix_titles
WHERE release_year IS NOT NULL
GROUP BY release_year
ORDER BY content_rank
LIMIT 20;
