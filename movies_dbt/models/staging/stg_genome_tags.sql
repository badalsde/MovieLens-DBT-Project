SELECT
    TRY_CAST(tagId AS BIGINT) as tag_id,
    TRIM(tag) as tag
FROM {{source('raw', 'raw_genome_tags')}}