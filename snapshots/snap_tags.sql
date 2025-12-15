{% snapshot snap_tags %}

{{
    config(
        target_schema='snapshots',
        unique_key='raw_key',
        strategy='timestamp',
        updated_at='tag_timestamp',
        invalidate_hard_deletes=True
        )
}}

select
    {{dbt_utils.generate_surrogate_key(['user_id','movie_id','tag'])}} as raw_key,
    user_id,
    movie_id,
    tag,
    cast(tag_timestamp as TIMESTAMP_LTZ) as tag_timestamp
from {{ref('src_tags')}}

{% endsnapshot %}