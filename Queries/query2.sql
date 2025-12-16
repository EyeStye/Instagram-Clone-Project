-- Finding the day of the week most users register on
SELECT 
  DAYNAME(created_at) AS registered_on,
  COUNT(*) AS count
FROM users
GROUP BY registered_on
ORDER BY count DESC;