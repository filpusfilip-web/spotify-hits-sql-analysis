--Which of 2023's most streamed songs appear in the full track catalog?
--Matching on normalized track name only (LOWER + TRIM), artist formats differ between datasets
--tracks has one row per genre: 89,741 unique track_id but only 73,609 unique track_name, DISTINCT so each hit matches at most once
--Example: "Sunflower - Spider-Man: Into the Spider-Verse" (Post Malone) is not in the catalog at all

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
DISTINCT(LOWER(TRIM(track_name))) AS tracks
FROM Spitfy_hits.tracks AS t_list
)

SELECT
COUNT(*) AS all_tracks,
COUNTIF(ct.tracks IS NULL) AS tracks_null,
ROUND(COUNTIF(ct.tracks IS NULL)*100 / COUNT(*) , 2) AS tracks_null_pct
FROM tracks_2023 AS t23
LEFT JOIN compare_tracks AS ct
ON ct.tracks = t23.track --LOWER(TRIM()) on both sides reduced unmatched hits from 526 to 501
;

--Result: 952 hits, 501 not found (52.63 %), 451 matched with avg popularity 71
