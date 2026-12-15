--How are 2023's top songs distributed by release year? Are the biggest hits new releases or older songs?

WITH top2023_clean AS(
SELECT
track_name AS tracks,
artist_s__name AS artist,
SAFE_CAST(streams AS INT64) AS streams,
released_year AS year
FROM Spitfy_hits.top2023 AS hits2023
)

SELECT 
year,
COUNT(*) AS songs_released,
ROUND(COUNT(tracks)*100 / SUM(COUNT(tracks)) OVER(), 2) AS songs_released_pct
FROM top2023_clean
GROUP BY year
ORDER BY year DESC;
