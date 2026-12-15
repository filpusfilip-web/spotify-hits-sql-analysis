WITH top2023_clean AS(
SELECT
track_name AS tracks,
artist_s__name AS artist,
SAFE_CAST(streams AS INT64) AS streams,
released_year AS year
FROM Spitfy_hits.top2023 AS hits2023
),
group_period AS (
SELECT 
streams,
tracks,
year,
CASE
  WHEN year = 2023 THEN '2023'
  WHEN year = 2022 THEN '2022'
  WHEN year >= 2018 THEN '2018-2021'
  ELSE 'Before 2018'
END AS release_period
FROM top2023_clean

)

SELECT 
release_period,
SUM(streams) AS period_streams,
COUNT(*) AS songs,
ROUND(SUM(streams)*100/SUM(SUM(streams))OVER(),2) AS stream_share_pct,
ROUND(COUNT(tracks)*100/SUM(COUNT(tracks))OVER(),2) AS track_share_pct
FROM group_period
GROUP BY release_period
ORDER BY MIN(year) DESC;
