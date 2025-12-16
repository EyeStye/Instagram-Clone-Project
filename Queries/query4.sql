-- finding which photo has the most likes, the user who posted it 
SELECT
  photo_id,
  image_url,
  COUNT(*) AS likes,
  username
FROM users
JOIN photos ON users.id = photos.user_id
JOIN likes ON likes.photo_id = photos.id
GROUP BY photo_id
HAVING likes = (
  SELECT MAX(likes)
  FROM (
    SELECT
      COUNT(*) AS likes
    FROM likes
    GROUP BY photo_id) AS sub
);