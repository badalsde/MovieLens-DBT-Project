WITH genome_tags AS(
    SELECT * FROM {{ ref('stg_genome_tags') }}
)

SELECT
    tag_id,
    INITCAP(tag) as tag_name
FROM genome_tags