SELECT
    TRY_CAST(userId AS BIGINT) as user_id,
    TRY_CAST(movieId AS BIGINT) as movie_id,
    TRY_CAST(rating AS DECIMAL(3,2)) as rating,
    TIMESTAMP_SECONDS(TRY_CAST(timestamp AS BIGINT))as rating_timestamp
FROM {{source('raw', 'raw_ratings')}}