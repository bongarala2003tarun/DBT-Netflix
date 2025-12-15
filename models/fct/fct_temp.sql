{{ config(
    materialized='incremental',
    unique_key='movie_id',
    incremental_strategy='merge'
) }}

select *
from {{ ref('dim_movies') }}
where movie_id is not null
