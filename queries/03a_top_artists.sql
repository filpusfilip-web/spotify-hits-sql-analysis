--Who are the top 10 artists of 2023 by streams, and what share of total streams do they account for?

WITH top2023_clean AS(
SELECT
artist_s__name AS artist,
SAFE_CAST(streams AS INT64) AS streams
FROM Spitfy_hits.top2023 AS hits2023
WHERE streams IS NOT NULL --streams for "Love Grows" is non-numeric in the source; SAFE_CAST returns NULL, so the row is excluded (953 → 952)
)

SELECT 
artist,
SUM(streams)AS artist_total_streams,
ROUND(SUM(streams)*100 / (SUM(SUM(streams))OVER()),2) AS stream_share_pct
FROM top2023_clean
GROUP BY artist
ORDER BY artist_total_streams DESC
LIMIT 10; --only top 10 shown to keep the result presentable

--Result (streams in bn, share %): The Weeknd 14.19 / 2.90, Taylor Swift 14.05 / 2.87, Ed Sheeran 13.91 / 2.84,
--Harry Styles 11.61 / 2.37, Bad Bunny 10.00 / 2.04 ... Imagine Dragons 5.27 / 1.08 (full table in README)
