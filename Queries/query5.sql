-- Finding the number of times an average user posts
SELECT
  COUNT(photos.id) AS total_pics,
  COUNT(DISTINCT users.id) AS total_users,
  COUNT(photos.id) / COUNT(DISTINCT users.id) AS avg
FROM users
LEFT JOIN photos ON photos.user_id = users.id; 

-- simple approach
SELECT 
  (SELECT COUNT(*) FROM photos) / (SELECT COUNT(*) FROM users) AS avg;