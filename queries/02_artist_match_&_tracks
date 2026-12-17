--Which artists appear in both datasets, and how many tracks do they have in each?
--LOWER(TRIM()) ensures all potential matches are included when joining in query
WITH artist_hits AS(
SELECT 
LOWER(TRIM(one_artist)) AS artist,
COUNT(track_name) AS top2023_hits
FROM Spitfy_hits.top2023, UNNEST(SPLIT(artist_s__name, ',')) AS one_artist
WHERE SAFE_CAST(streams AS INT64) IS NOT NULL --filters out (1) damaged data from streams column (953->952 tracks)
GROUP BY artist
),

list_tracks AS(
SELECT 
LOWER(TRIM(one_artist)) AS artist, --Separated artists in table
COUNT(DISTINCT t_list.track_name) AS catalog_tracks
FROM Spitfy_hits.tracks  AS t_list, UNNEST(SPLIT(artists, ';')) AS one_artist --delimiter in SPLIT is different for both tables
GROUP BY artist
)

--SELECT COUNT(*) FROM artist_hits --698 splitting artists collaborating into separate artists
--SELECT COUNT(*) FROM artist_hits AS h INNER JOIN list_tracks AS l ON l.artist = h.artist --457 matched artists after split

SELECT 
h.artist, h.top2023_hits, l.catalog_tracks
FROM artist_hits AS h
INNER JOIN list_tracks AS l
ON l.artist = h.artist
ORDER BY h.top2023_hits DESC ; 
