--Exploratory step: songs per single release year, grouped into periods in 04b
--How are 2023's top songs distributed by release year? Are the biggest hits new releases or older songs?

WITH top2023_clean AS(
SELECT
track_name AS tracks,
SAFE_CAST(streams AS INT64) AS streams,
released_year AS year
FROM Spitfy_hits.top2023 AS hits2023
)

SELECT 
year,
COUNT(*) AS songs_released,
ROUND(COUNT(*)*100 / SUM(COUNT(*)) OVER(), 2) AS songs_released_pct
FROM top2023_clean
WHERE streams IS NOT NULL --streams for "Love Grows" is non-numeric in the source; SAFE_CAST returns NULL, so the row is excluded (953 → 952)
GROUP BY year
ORDER BY year DESC;
