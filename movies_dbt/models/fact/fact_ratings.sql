{{
    config(
        materialized = 'incremental',
        on_schema_change='fail'
    )
}}

WITH src_ratings AS(
    SELECT * FROM {{ ref("stg_ratings") }}
)

SELECT
    user_id,
    movie_id,
    rating,
    rating_timestamp
FROM src_ratings
WHERE rating IS NOT NULL

{% if is_incremental() %}
  and rating_timestamp >= coalesce((select max(rating_timestamp) from {{ this }}), '1900-01-01')
{% endif %}