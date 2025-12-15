with raw_movies AS(
    select * from NETFLIX.RAW.RAW_MOVIES
)
SELECT
    movieId AS MOVIE_ID,
    title,
    genres
FROM raw_movies