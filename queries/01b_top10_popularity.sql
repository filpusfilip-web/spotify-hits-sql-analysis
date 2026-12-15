--Which of 2023's most streamed songs appear in the full track catalog, and how popular are they there?
--Matching on normalized track name only (LOWER + TRIM), see 01a for match rate (451 of 952 hits matched)
--Popularity (0-100) reflects recent plays, not lifetime streams, e.g. Dance Monkey has 53 and Christmas songs score close to 0
--Limitation: different songs with the same title can match, e.g. "flowers" by Lauren Spencer Smith gets Miley Cyrus' popularity

WITH top2023_clean AS(
SELECT
track_name AS track,
artist_s__name AS artist,
SAFE_CAST(streams AS INT64) AS streams,
released_year
FROM Spitfy_hits.top2023 AS hits2023
),

tracks_2023 AS(
SELECT 
LOWER(TRIM(track)) AS track, artist, streams, released_year
FROM top2023_clean
WHERE streams IS NOT NULL --streams for "Love Grows" is non-numeric in the source; SAFE_CAST returns NULL, so the row is excluded (953 → 952)
),
compare_tracks AS(
SELECT 
LOWER(TRIM(track_name)) AS tracks,
MAX(popularity) AS popularity --one row per track name; covers or similar songs often have lower popularity, so MAX picks the likely original
FROM Spitfy_hits.tracks AS t_list
GROUP BY tracks
)

SELECT 
artist,
track,
streams,
popularity
FROM tracks_2023 AS t23
INNER JOIN compare_tracks AS ct --only hits found in the catalog (451 rows)
ON ct.tracks = t23.track
ORDER BY streams DESC
LIMIT 10;

--Result: avg popularity for all 451 matched hits is 71
