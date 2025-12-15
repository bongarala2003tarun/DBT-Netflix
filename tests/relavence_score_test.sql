select 
relevance
from {{ref("src_genome_score")}}
where relevance<3