USE mangomusic; 

SELECT 
	ar.name AS artist_name, 
    ar.primary_genre AS genre, 
    COUNT(DISTINCT al.album_id) AS total_albums_played, 
    COUNT(ap.play_id) AS total_plays, 
    COUNT(DISTINCT ap.user_id) AS unique_listeners 
FROM album_plays ap 
JOIN albums al ON ap.album_id = al.album_id
JOIN artists ar ON al.artist_id = ar.artist_id
GROUP BY ar.artist_id, ar.name, ar.primary_genre
ORDER BY total_plays DESC
Limit 20;

