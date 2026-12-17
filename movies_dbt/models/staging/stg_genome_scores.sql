SELECT
    TRY_CAST(movieId AS BIGINT) AS movie_id,
    TRY_CAST(tagId AS BIGINT) AS tag_id,
    TRY_CAST(relevance AS DOUBLE) AS relevance

FROM {{ source('raw', 'raw_genome_scores') }}