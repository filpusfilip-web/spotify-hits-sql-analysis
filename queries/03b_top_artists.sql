WITH top2023_clean AS(
SELECT
artist_s__name AS artist,
SAFE_CAST(streams AS INT64) AS streams
FROM Spitfy_hits.top2023 AS hits2023
),
stream_shares AS (
 SELECT
 artist,
 SUM(streams)AS artist_total_streams,
 ROUND(SUM(streams)*100 / (SUM(SUM(streams))OVER()),2) AS stream_share_pct,
 RANK() OVER (ORDER BY SUM(streams)DESC) as rnk
 FROM top2023_clean
 GROUP BY artist
 ORDER BY artist_total_streams DESC
)
SELECT
SUM(stream_share_pct)
FROM stream_shares
WHERE rnk <= 10;
