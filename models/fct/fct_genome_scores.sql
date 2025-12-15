{{config(
    materialized='incremental',
    on_schema_change='fail'
)}}

with src_scores as(
    select * from {{ref("src_genome_score")}}

)

select
    movie_id,
    tag_id,
    round(relevance,3) as relevance_score,
    load_time
from src_scores
where relevance>0

{% if is_incremental() %}
and load_time>(select max(load_time) from {{this}})
{% endif %}

