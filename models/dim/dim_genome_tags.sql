WITH SRC_GENEOME_TAGS AS(
    SELECT * FROM {{ref("src_genome_tags")}}
)

select
    tag_id,
    initcap(trim(tag)) as tag_name
from src_genome_tags