-- finding the top 5 most commonly used hashtags
WITH cte_top_5 AS
  (SELECT 
    tag_name,
    COUNT(*) AS count,
    DENSE_RANK() OVER (ORDER BY COUNT(*) DESC) AS the_rank
  FROM photo_tags
  JOIN tags ON tags.id = photo_tags.tag_id
  GROUP BY tags.id
  ORDER BY the_rank)

SELECT
  tag_name,
  count,
  the_rank
FROM cte_top_5
WHERE the_rank <= 5;