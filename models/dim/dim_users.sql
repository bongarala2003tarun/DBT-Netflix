with movies_ratings_combined as(
    select  user_id from {{ref("src_ratings")}}
    union
    select  user_id from {{ref("src_tags")}}
)


select * from movies_ratings_combined order by user_id asc