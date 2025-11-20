USE mangomusic; 

SELECT 
	CASE WHEN completed = TRUE THEN 'Completed' ELSE 'Incompleted' END AS play_status, 
    COUNT(play_id) AS total_plays, 
    ROUND(COUNT(play_id)/(SELECT COUNT(play_id)FROM album_plays)*100,2)
    AS percentage
    FROM album_plays
    GROUP BY completed; 
    
    SELECT COUNT(*) FROM album_plays;
    SELECT COUNT(*) FROM album_plays WHERE completed = TRUE;