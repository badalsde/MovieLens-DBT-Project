WITH src_movies AS(
    select * from {{ ref("stg_movies") }}
)

select
    movie_id,
    INITCAP(titile) as movies_title,
    SPLIT(genres, '\\|') as genre_array,
    genres
from src_movies