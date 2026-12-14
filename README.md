# What Makes a Spotify Hit?

A SQL analysis comparing Spotify's most streamed songs of 2023
with a catalog of 114,000 tracks across 125 genres.

## Questions
1. Which of 2023's most streamed songs appear in the full track catalog,
   and how popular are they there?
2. Which artists appear in both datasets, and how many tracks do they have in each?
3. Who are the top 10 artists of 2023 by streams, and what share of
   total streams do they account for?
4. How are 2023's top songs distributed by release year?
   Are the biggest hits new releases or older songs?
5. What might the top artists have earned from streaming in 2023?
   (Estimate based on an assumed payout of USD 0.003–0.005 per stream.)
6. Do 2023's hits differ from the average track in tempo,
   danceability or energy?

## Data
- [Most Streamed Spotify Songs 2023](https://www.kaggle.com/code/rajatraj0502/most-streamed-spotify-songs-2023) (Kaggle): streams, release date, chart data
- [Spotify Tracks Dataset](https://www.kaggle.com/code/jessieangelica/spotify-tracks-dataset) (Kaggle): popularity, genre and audio features

## Method
SQL in Google BigQuery. (To be completed)

## Key Insights
(To be completed)

## Limitations
- Royalty figures are rough estimates, not actual payouts.
- The datasets are matched on track and artist name, which may miss
  some songs due to differences in spelling.
