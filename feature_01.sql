USE mangomusic;

SELECT
u.subscription_type,
COUNT(DISTINCT u.user_id) AS total_users,  
COUNT(ap.play_id) AS total_plays, 
ROUND(COUNT(ap.play_id)/ COUNT(DISTINCT u.user_id),2)
AS avg_plays_per_user
FROM users u 
LEFT JOIN album_plays ap 
	ON u.user_id = ap.user_id
GROUP BY u.subscription_type
ORDER BY u.subscription_type;

SELECT subscription_type, COUNT(*) FROM users GROUP BY subscription_type;

SELECT u.subscription_type, COUNT(ap.play_id) FROM album_plays ap JOIN users u ON ap.user_id = u.user_id GROUP BY u.subscription_type;