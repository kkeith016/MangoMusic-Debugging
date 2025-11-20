USE mangomusic; 


SELECT
    ar.primary_genre AS genre,
    COUNT(DISTINCT al.album_id) AS total_albums,
    COUNT(ap.play_id) AS total_plays,
    COUNT(DISTINCT ar.artist_id) AS total_artists
FROM album_plays ap
JOIN albums al
    ON ap.album_id = al.album_id
JOIN artists ar
    ON al.artist_id = ar.artist_id
GROUP BY ar.primary_genre
ORDER BY total_plays DESC;

SELECT COUNT(DISTINCT primary_genre) FROM artists;

SELECT ar.primary_genre, COUNT(ap.play_id) FROM album_plays ap JOIN albums al ON ap.album_id = al.album_id JOIN artists ar ON al.artist_id = ar.artist_id GROUP BY ar.primary_genre ORDER BY COUNT(ap.play_id) DESC LIMIT 1;