WITH g_score AS(
    SELECT * FROM {{ ref("stg_genome_scores") }}
)

SELECT * 
FROM g_score 
WHERE relevance >0