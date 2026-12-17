# What Makes a Spotify Hit?

Using SQL in BigQuery, I compared Spotify's 952 most-streamed songs of 2023 with a 114k-track catalog. Recent releases dominate the chart, but songs released before 2018 drive 38% of streams from just 18% of tracks. Hits stand out mainly through higher danceability.

## Questions
1. Which of 2023's most streamed songs appear in the full track catalog,
   and how popular are they there?
2. Which artists appear in both datasets, and how many tracks do they have in each?
3. Who are the top 10 artists of 2023 by streams, and what share of
   total streams do they account for?
4. How are 2023's top songs distributed by release year?
   Are the biggest hits new releases or older songs?
5. What are the top artists' estimated lifetime Spotify earnings from their 2023 chart songs?
   (Estimate based on an assumed payout of USD 0.003–0.005 per stream.)
6. Do 2023's hits differ from the average track in tempo,
   danceability, energy or valence?

## Results
### Question 1. [01a](queries/01a_catalog_match.sql), [01b](queries/01b_top10_popularity.sql)
| Rank | Track | Artist | Streams (bn) | Popularity |
|-----:|-------|--------|-------------:|-----------:|
| 1  | Blinding Lights   | The Weeknd                 | 3.70 | 91 |
| 2  | Shape of You      | Ed Sheeran                 | 3.56 | 86 |
| 3  | Someone You Loved | Lewis Capaldi              | 2.89 | 87 |
| 4  | Dance Monkey      | Tones and I                | 2.86 | 53 |
| 5  | One Dance         | Drake, WizKid, Kyla        | 2.71 | 85 |
| 6  | Stay              | The Kid Laroi, Justin Bieber | 2.67 | 89 |
| 7  | Believer          | Imagine Dragons            | 2.59 | 88 |
| 8  | Closer            | The Chainsmokers, Halsey   | 2.59 | 84 |
| 9  | Starboy           | The Weeknd, Daft Punk      | 2.57 | 90 |
| 10 | Perfect           | Ed Sheeran                 | 2.56 | 87 |

*451 of 952 hits (47%) were found in the catalog after matching on normalized track name. Popularity (0–100) reflects recent plays, not lifetime streams.*

### Question 2. [02](queries/02_artist_match.sql)
| Rank | Artist         | Top 2023 hits | Catalog tracks |
|-----:|----------------|--------------:|---------------:|
| 1    | Bad Bunny      | 40 | 64 |
| 2    | Taylor Swift   | 38 | 13 |
| 3    | The Weeknd     | 37 | 28 |
| 4    | Kendrick Lamar | 23 | 8  |
| 5    | SZA            | 23 | 3  |
| 6    | Feid           | 21 | 28 |
| 7    | Drake          | 19 | 17 |
| 8    | Harry Styles   | 17 | 2  |
| 9    | 21 Savage      | 14 | 4  |
| 10   | Ed Sheeran     | 14 | 28 |

*457 of 698 artists (65%) on the 2023 list also appear in the catalog. Collaborations are split into separate artists, so a featured artist counts the track too. Top 10 shown to keep the result presentable.*

### Question 3. [03a](queries/03a_top_artists.sql), [03b](queries/03b_top_artists.sql)
| Rank | Artist          | Streams (bn) | Share (%) |
|-----:|-----------------|-------------:|----------:|
| 1    | The Weeknd      | 14.19 | 2.90 |
| 2    | Taylor Swift    | 14.05 | 2.87 |
| 3    | Ed Sheeran      | 13.91 | 2.84 |
| 4    | Harry Styles    | 11.61 | 2.37 |
| 5    | Bad Bunny       | 10.00 | 2.04 |
| 6    | Olivia Rodrigo  | 7.44  | 1.52 |
| 7    | Eminem          | 6.18  | 1.26 |
| 8    | Bruno Mars      | 5.85  | 1.19 |
| 9    | Arctic Monkeys  | 5.57  | 1.14 |
| 10   | Imagine Dragons | 5.27  | 1.08 |

**The top 10 artists account for 19.21 % of all streams.**

| Rank | Track             | Artist                        | Streams (bn) | Released |
|-----:|-------------------|-------------------------------|-------------:|---------:|
| 1    | Blinding Lights   | The Weeknd                    | 3.70 | 2019 |
| 2    | Shape of You      | Ed Sheeran                    | 3.56 | 2017 |
| 3    | Someone You Loved | Lewis Capaldi                 | 2.89 | 2018 |
| 4    | Dance Monkey      | Tones and I                   | 2.86 | 2019 |
| 5    | Sunflower         | Post Malone, Swae Lee         | 2.81 | 2018 |
| 6    | One Dance         | Drake, WizKid, Kyla           | 2.71 | 2016 |
| 7    | STAY              | Justin Bieber, The Kid Laroi  | 2.67 | 2021 |
| 8    | Believer          | Imagine Dragons               | 2.59 | 2017 |
| 9    | Closer            | The Chainsmokers, Halsey      | 2.59 | 2016 |
| 10   | Starboy           | The Weeknd, Daft Punk         | 2.57 | 2016 |

### Question 4. [04a](queries/04a_release_year.sql), [04b](queries/04b_release_year.sql)
| Release period | Streams | Songs | Stream share (%) | Track share (%) |
|----------------|--------:|------:|-----------------:|----------------:|
| 2023           | 25,808,484,104  | 175 | 5.27  | 18.38 |
| 2022           | 116,402,377,962 | 402 | 23.78 | 42.23 |
| 2018–2021      | 161,413,289,867 | 202 | 32.98 | 21.22 |
| Before 2018    | 185,834,676,609 | 173 | 37.97 | 18.17 |

### Question 5. [05](queries/05_topartist_lifetime_revenue.sql)
| Rank | Artist          | Streams (bn) | Revenue low (USD m) | Revenue high (USD m) |
|-----:|-----------------|-------------:|--------------------:|---------------------:|
| 1    | The Weeknd      | 14.19 | 42.6 | 70.9 |
| 2    | Taylor Swift    | 14.05 | 42.2 | 70.3 |
| 3    | Ed Sheeran      | 13.91 | 41.7 | 69.5 |
| 4    | Harry Styles    | 11.61 | 34.8 | 58.0 |
| 5    | Bad Bunny       | 10.00 | 30.0 | 50.0 |
| 6    | Olivia Rodrigo  | 7.44  | 22.3 | 37.2 |
| 7    | Eminem          | 6.18  | 18.6 | 30.9 |
| 8    | Bruno Mars      | 5.85  | 17.5 | 29.2 |
| 9    | Arctic Monkeys  | 5.57  | 16.7 | 27.8 |
| 10   | Imagine Dragons | 5.27  | 15.8 | 26.4 |

*Estimated lifetime streaming revenue from songs on the 2023 list, assuming USD 0.003–0.005 per stream. Revenue is shared between labels, songwriters and artists, so the artist's own share is lower.*

### Question 6. [06](queries/06_diff_track_properties.sql)
| Dataset    | Tempo (BPM) | Danceability | Energy | Valence |
|------------|------------:|-------------:|-------:|--------:|
| All tracks | 122 | 56 | 63 | 47 |
| Top 2023   | 123 | 67 | 64 | 51 |
| Difference | +1  | **+11** | +1 | +4 |

*Danceability, energy and valence on a 0–100 scale. All tracks deduplicated to one row per track_id.*
*Difference calculated by hand*


## Data
- [Most Streamed Spotify Songs 2023](https://www.kaggle.com/datasets/nelgiriyewithana/top-spotify-songs-2023) (Kaggle): 953 tracks (952 after cleaning) with lifetime stream counts. Used columns: `track_name`, `artist_s__name`, `streams`, `released_year`, `bpm`, `danceability_%`, `energy_%`, `valence_%`
  
- [Spotify Tracks Dataset](https://www.kaggle.com/datasets/maharshipandya/-spotify-tracks-dataset) (Kaggle): ~114,000 tracks, 1,000 per genre. Used columns: `track_id`, `track_name`, `artists`, `track_genre`, `popularity`, `tempo`, `danceability`, `energy`, `valence`

## How to Reproduce
1. Download both CSV files from the links under **Data**.
2. In Google BigQuery (the free Sandbox works), create a dataset named `Spitfy_hits`. (I misspelled upon creation meaning if you name it `Spotify_hits`, it will require you to rewrite the call on this dataset in all files)
3. Upload the files as tables named `top2023` and `tracks`, with schema auto-detect enabled.
4. Run the files in `queries/` in numerical order (01a → 06).

Note: BigQuery renames `artist(s)_name` to `artist_s__name` on upload.

## Method
**SQL techniques:** CTEs · window functions (`SUM() OVER()`, `RANK()`) · joins (`INNER`, `LEFT`, `CROSS`) · `UNION ALL` · aggregate functions (`COUNT`, `SUM`, `AVG`, `MAX`) with `GROUP BY` · `CASE WHEN` · normalization (`LOWER(TRIM())`, `DISTINCT`, `SAFE_CAST`) · array handling (`SPLIT` + `UNNEST`)
- SQL in Google BigQuery.
- Data collected from Kaggle
- Anthropic's Claude and Google's Gemini used for gathering information and structuring of GitHub content as well as revising final touches in SQL-files.

## Key Insights
### Question 1.
Dance Monkey ranks among the most streamed songs, yet scores only 53 in popularity, compared to 84–91 for the rest of the top 10. Since Spotify's popularity score is driven mainly by recent listening, this suggests a song that peaked earlier and has since cooled off. High total streams and current popularity measure different things.

### Question 2.
457 of 698 artists (65%) on the 2023 top list also appear in the catalog. The gap is largely explained by how the catalog was built: it contains a fixed sample of 1,000 tracks per genre, so many artists are simply not included. A smaller share may come from spelling differences between the datasets.

Catalog counts should therefore not be read as full discographies. Only Bad Bunny, Feid and Ed Sheeran have more tracks in the catalog than on the 2023 list.

### Question 3.
The Weeknd leads with 14.2 billion lifetime streams (2.9% of all streams on the list), roughly 1.7 streams per person on Earth. Five artists exceed one stream per person.

None of the top 10 songs were released in 2023; the oldest dates back to 2016. The list therefore measures the most streamed songs in 2023, not the biggest new releases. A natural follow-up is to rank songs released in 2023 only.

Broken down by region, this kind of data could support decisions on artist partnerships, pricing and local editorial playlists.

### Question 4.
42% of the songs on the list were released in 2022, consistent with charts being driven by recent releases. Yet songs released before 2018 make up only 18% of the tracks but 38% of the streams.

Part of this is time: older songs have had more years to collect streams, so the data cannot prove they are "timeless". Still, the pattern supports giving catalog hits visibility, for example through decade playlists that reach both younger listeners and those revisiting older music.

### Question 5.
The Weeknd's tracks on the 2023 list generated an estimated $42.6–70.9 million, assuming $0.003–0.005 per stream. This covers Spotify streams only, not YouTube, radio or other platforms. The amount is paid to rights holders and is split between labels, publishers, songwriters, producers and featured artists, so the artist's own share is considerably lower.

### Question 6.
Top 2023 hits score clearly higher on danceability (67 vs 56) and somewhat higher on valence (51 vs 47), while tempo and energy are nearly identical. Hits appear to be more danceable and slightly more positive, though this shows an association, not a cause.

### Conclusion
The 2023 chart is dominated by recent releases: 60% of the songs came out in 2022–2023. Yet older songs collect a disproportionate share of streams, largely because lifetime streams reward time on the platform. Among the traits measured, hits stand out mainly through higher danceability and slightly more positive valence. Whether early success predicts long-term relevance cannot be answered with this data, and would require tracking streams over time.

## Limitations
- Royalty figures are rough estimates based on public industry rates (https://labelgrid.com/tools/spotify-royalty-calculator/) and should not be read as actual payouts.
- The datasets are matched on track and artist name, which may miss some songs due to differences in spelling.
- Popularity column used for each track may override other tracks and artists when using MAX() function.
- Query for question 2 allows featured artists to include songs in their separate discography, thereby number of artists may differ from other results in this project - for example Drake, WizKid, Kyla from results in Question 1 are divided and defined as separate artists.
- Questions answered in this project were not queried in order, completed 3-6 before 1 and 2 which may cause differences in interpretations and outputs.
