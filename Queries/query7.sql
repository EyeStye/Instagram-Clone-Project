-- finding the users who have liked every single photo posted on the site (maybe bots?)
SELECT
  username
FROM likes
JOIN users ON users.id = likes.user_id
GROUP BY user_id
HAVING COUNT(*) = (SELECT COUNT(*) FROM photos);