WITH fact_ratings AS(
    SELECT * FROM {{ref("fact_ratings")}}
),
seed_dates AS(
    SELECT * FROM {{ref("seed_movie_release_dates")}}
)

SELECT
    r.*,
    CASE 
        WHEN s.release_date IS NULL THEN 'unknown'
        ELSE 'known'
    END AS release_info_avaiable
FROM fact_ratings r
LEFT JOIN seed_dates s
ON r.movie_id = s.movie_id