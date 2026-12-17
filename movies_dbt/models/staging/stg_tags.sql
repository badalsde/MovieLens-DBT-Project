SELECT
    TRY_CAST(userId AS BIGINT) as user_id,
    TRY_CAST(movieId AS BIGINT) as movie_id,
    TRIM(tag) as tag,
    TIMESTAMP_SECONDS(TRY_CAST(timestamp AS BIGINT)) as tag_timestamp
FROM {{source('raw','raw_tags')}}