--Do 2023's hits differ from the average spotify track dataset in tempo, danceability, energy or valence?
--No NULL values in tempo, danceability and energy from tracks dataset
--tracks has one row per genre, DISTINCT reduces to one row per track_id and does not skew results
WITH avg_tracks AS(
SELECT 
'All tracks' AS dataset,
ROUND(AVG(tempo),0) AS avg_bpm,
ROUND(AVG(danceability*100),0) AS avg_danceability, --converted to align with columns from top2023
ROUND(AVG(energy*100),0) AS avg_energy, --converted to align with columns from top2023
ROUND(AVG(valence*100),0) AS avg_valence --converted to align with columns from top2023
FROM (SELECT DISTINCT track_id, tempo, danceability, energy, valence FROM Spitfy_hits.tracks)
)
,
avg_top2023 AS(
SELECT 
'Top 2023' AS dataset,
ROUND(AVG(bpm),0) AS avg_bpm,
ROUND(AVG(`danceability_%`),0) AS avg_danceability, 
ROUND(AVG(`energy_%`),0) AS avg_energy,
ROUND(AVG(`valence_%`),0) AS avg_valence
FROM Spitfy_hits.top2023
WHERE SAFE_CAST(streams AS INT64) IS NOT NULL --excludes "Love Grows" (non-numeric streams), same 952 base as the other queries
)

--Same columns in both CTEs, so the rows can be stacked with UNION ALL
SELECT * FROM avg_tracks
UNION ALL
SELECT * FROM avg_top2023;

--Result:
--dataset    | avg_bpm | avg_danceability | avg_energy | avg_valence
--All tracks | 122     | 56               | 63         | 47
--Top 2023   | 123     | 67               | 64         | 51
