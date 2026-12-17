SELECT
    TRY_CAST(movieId AS BIGINT) as movie_id,
    TRIM(title) as titile,
    genres
FROM {{source('raw','raw_movies')}}