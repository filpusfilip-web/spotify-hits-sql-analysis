--How are 2023's top songs distributed by release year? Are the biggest hits new releases or older songs?
--Periods grouped from the yearly breakdown in 04a

WITH top2023_clean AS(
SELECT
track_name AS tracks,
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
WHERE streams IS NOT NULL --streams for "Love Grows" is non-numeric in the source; SAFE_CAST returns NULL, so the row is excluded (953 → 952)
)

SELECT 
release_period,
SUM(streams) AS period_streams,
COUNT(*) AS songs,
ROUND(SUM(streams)*100/SUM(SUM(streams))OVER(),2) AS stream_share_pct,
ROUND(COUNT(*)*100/SUM(COUNT(*))OVER(),2) AS track_share_pct
FROM group_period
GROUP BY release_period
ORDER BY MIN(year) DESC;

--Result:
--release_period | period_streams  | songs | stream_share_pct | track_share_pct
--2023           | 25808484104     | 175   | 5.27             | 18.38
--2022           | 116402377962    | 402   | 23.78            | 42.23
--2018-2021      | 161413289867    | 202   | 32.98            | 21.22
--Before 2018    | 185834676609    | 173   | 37.97            | 18.17
