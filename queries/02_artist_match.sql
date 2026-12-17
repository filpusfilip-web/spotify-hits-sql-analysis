--Which artists appear in both datasets, and how many tracks do they have in each?
--LOWER(TRIM()) ensures all potential matches are included when joining in query
/*By checking amount of songs per genre,
SELECT track_genre, COUNT(*) FROM Spitfy_hits.tracks
GROUP BY track_genre ORDER BY 2 DESC
Output shows 1000 songs per genre.*/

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
ORDER BY h.top2023_hits DESC
LIMIT 10; --only top 10 shown to keep the result presentable, full result is 457 artists

--Result: 457 of 698 artists in top2023 (65%) also appear in the catalog
--artist         | top2023_hits | catalog_tracks
--bad bunny      | 40           | 64
--taylor swift   | 38           | 13
--the weeknd     | 37           | 28
--kendrick lamar | 23           | 8
--sza            | 23           | 3
--feid           | 21           | 28
--drake          | 19           | 17
--harry styles   | 17           | 2
--21 savage      | 14           | 4
--ed sheeran     | 14           | 28

