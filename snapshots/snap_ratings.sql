{% snapshot snap_ratings %}

{{
    config(
        target_schema='snapshots',
        unique_key='raw_key',
        strategy='timestamp',
        updated_at='rating_timestamp'
    )
}}

select
    {{dbt_utils.generate_surrogate_key(['user_id','movie_id','rating'])}} as raw_key,
    user_id,
    movie_id,
    rating,
    rating_timestamp
from {{ref("src_ratings")}}

{% endsnapshot %}