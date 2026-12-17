SELECT
    movie_id,
    tag_id,
    relevance
FROM {{ ref('fact_genome_scores')}}
WHERE relevance <= 0