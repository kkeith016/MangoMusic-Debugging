USE mangomusic; 

SELECT
u.country,
COUNT(DISTINCT u.user_id) AS total_users,  
COUNT(ap.play_id) AS total_plays, 
ROUND(COUNT(ap.play_id)/ COUNT(DISTINCT u.user_id),2) 
AS avg_plays_per_user
FROM users u 
LEFT JOIN album_plays ap 
	ON u.user_id = ap.user_id
GROUP BY u.country
ORDER BY total_plays DESC
LIMIT 15; 