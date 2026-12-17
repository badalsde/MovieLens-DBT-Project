WITH ratings AS(
    select distinct user_id from {{ ref('stg_ratings') }}
),
tags AS(
    select distinct user_id from {{ ref('stg_tags') }}
)

SELECT DISTINCT user_id
FROM (
    SELECT * FROM ratings
    UNION
    SELECT * FROM tags
)