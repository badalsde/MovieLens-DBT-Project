SELECT
    TRY_CAST(movieId AS BIGINT) AS movie_id,
    NULLIF(TRIM(imdbId), '') AS imdb_id,
    NULLIF(TRIM(tmdbId), '') AS tmdb_id
FROM {{ source('raw', 'raw_links') }}