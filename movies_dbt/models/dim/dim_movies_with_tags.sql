{{
    config(
        materialized = 'ephemeral',
    )
}}

WITH movies AS(
    SELECT * FROM {{ ref("stg_movies") }}
),
tags AS(
    SELECT * FROM {{ ref("stg_tags")}}
),
scores AS(
    SELECT * FROM {{ ref("stg_genome_scores") }}
)

SELECT
    m.movie_id,
    m.movie_title,
    m.genres,
    t.tag_name,
    t.relevance_score
FROM movies m 
LEFT JOIN scores s ON m.movie_id = s.movie_id
LEFT JOIN tags t ON t.tag_id = s.tag_id