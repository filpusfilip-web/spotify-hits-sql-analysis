--What might the top artists have earned from streaming? (assumed payout USD 0.003-0.005 per stream)

WITH top2023_clean AS(
SELECT
artist_s__name AS artist,
SAFE_CAST(streams AS INT64) AS streams,
released_year AS years
FROM Spitfy_hits.top2023 AS hits2023
WHERE streams IS NOT NULL --streams for "Love Grows" is non-numeric in the source; SAFE_CAST returns NULL, so the row is excluded (953 → 952)
),
/*Assume an average payout per royalty aligned with LabelGrid, the complexity of royalty pool system
makes it difficult to estimate payout per artist, their associates and different countries
These numbers are an estimated lifetime revenue for the top 10 artists and their songs on the top 952 list*/
payout_assumption AS(
SELECT
  0.003 AS payout_low,
  0.005 AS payout_high
)

SELECT 
SUM(2023-years) AS years_published,
t.artist,
SUM(t.streams)AS artist_total_streams,
ROUND(a.payout_low * SUM(t.streams)/1000000, 1) AS low_revenue_musd,
ROUND(a.payout_high * SUM(t.streams)/1000000, 1) AS high_revenue_musd
FROM top2023_clean AS t
CROSS JOIN payout_assumption AS a
GROUP BY  a.payout_low, a.payout_high,t.artist
ORDER BY artist_total_streams DESC
LIMIT 10; --only top 10 shown to keep the result presentable

--Result (USD m, low-high): The Weeknd 42.6-70.9, Taylor Swift 42.2-70.3, Ed Sheeran 41.7-69.5 ... Imagine Dragons 15.8-26.4 (full table in README)
