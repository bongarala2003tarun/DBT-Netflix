{{
    config(
        materialized='incremental',
        on_schema_change='fail'
    )
}}

WITH src_ratings AS (
    SELECT *
    FROM {{ ref('src_ratings') }}
)

SELECT *
FROM src_ratings
WHERE rating IS NOT NULL

{% if is_incremental() %}
  AND rating_timestamp > (SELECT max(rating_timestamp) FROM {{ this }})
{% endif %}
