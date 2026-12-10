
-- AWE: Database Testing Queries


-- 1. Display all users.
SELECT *
FROM USER_ACCOUNT;


-- 2. Display all movies.
SELECT *
FROM MOVIE;


-- 3. Display all songs.
SELECT *
FROM MUSIC;


-- 4. Display all moods.
SELECT *
FROM MOOD;


-- 5. Display all playlists.
SELECT *
FROM PLAYLIST;


-- 6. Display the moods associated with each movie.
SELECT
    m.movie_title,
    d.mood_name,
    mm.mood_score
FROM MOVIE m
JOIN MOVIE_MOOD mm
    ON m.movie_ID = mm.movie_ID
JOIN MOOD d
    ON mm.mood_ID = d.mood_ID
ORDER BY m.movie_title, d.mood_name;


-- 7. Display the moods associated with each song.
SELECT
    s.song_title,
    s.artist_name,
    d.mood_name,
    sm.mood_score
FROM MUSIC s
JOIN SONG_MOOD sm
    ON s.song_ID = sm.song_ID
JOIN MOOD d
    ON sm.mood_ID = d.mood_ID
ORDER BY s.song_title, d.mood_name;


-- 8. Display songs associated with each movie's soundtrack.
SELECT
    m.movie_title,
    s.song_title,
    s.artist_name
FROM MOVIE_SOUNDTRACK ms
JOIN MOVIE m
    ON ms.movie_ID = m.movie_ID
JOIN MUSIC s
    ON ms.song_ID = s.song_ID
ORDER BY m.movie_title, s.song_title;


-- 9. Display playlists with their associated users and movies.
SELECT
    p.playlist_name,
    u.username,
    m.movie_title,
    p.preferred_genre,
    p.created_date
FROM PLAYLIST p
JOIN USER_ACCOUNT u
    ON p.user_ID = u.user_ID
JOIN MOVIE m
    ON p.movie_ID = m.movie_ID
ORDER BY p.playlist_name;


-- 10. Display all songs in each playlist.
SELECT
    p.playlist_name,
    ps.track_position,
    s.song_title,
    s.artist_name
FROM PLAYLIST_SONG ps
JOIN PLAYLIST p
    ON ps.playlist_ID = p.playlist_ID
JOIN MUSIC s
    ON ps.song_ID = s.song_ID
ORDER BY p.playlist_name, ps.track_position;


-- 11. Calculate the total duration of each playlist.
SELECT
    p.playlist_name,
    ROUND(SUM(s.song_duration_seconds) / 60, 2)
        AS total_duration_minutes
FROM PLAYLIST p
JOIN PLAYLIST_SONG ps
    ON p.playlist_ID = ps.playlist_ID
JOIN MUSIC s
    ON ps.song_ID = s.song_ID
GROUP BY p.playlist_ID, p.playlist_name;


-- 12. Find the most frequently included songs.
SELECT
    s.song_title,
    s.artist_name,
    COUNT(ps.playlist_ID) AS playlist_count
FROM MUSIC s
JOIN PLAYLIST_SONG ps
    ON s.song_ID = ps.song_ID
GROUP BY s.song_ID, s.song_title, s.artist_name
ORDER BY playlist_count DESC, s.song_title;


-- 13. Find the highest-rated movie in each genre.
SELECT
    movie_title,
    genre,
    movie_rating
FROM MOVIE m
WHERE movie_rating = (
    SELECT MAX(m2.movie_rating)
    FROM MOVIE m2
    WHERE m2.genre = m.genre
);


-- 14. Find songs by a particular artist.
SELECT
    song_title,
    artist_name,
    genre
FROM MUSIC
WHERE artist_name = 'Hans Zimmer';


-- 15. Count the number of songs in each music genre.
SELECT
    genre,
    COUNT(*) AS song_count
FROM MUSIC
GROUP BY genre
ORDER BY song_count DESC;


-- 16. Count the number of playlists created by each user.
SELECT
    u.username,
    COUNT(p.playlist_ID) AS playlist_count
FROM USER_ACCOUNT u
LEFT JOIN PLAYLIST p
    ON u.user_ID = p.user_ID
GROUP BY u.user_ID, u.username
ORDER BY u.username;


-- 17. Display the number of songs associated with each movie.
SELECT
    m.movie_title,
    COUNT(ms.song_ID) AS soundtrack_song_count
FROM MOVIE m
LEFT JOIN MOVIE_SOUNDTRACK ms
    ON m.movie_ID = ms.movie_ID
GROUP BY m.movie_ID, m.movie_title
ORDER BY m.movie_title;


-- 18. Find movies released in a particular year.
SELECT
    movie_title,
    release_date,
    genre
FROM MOVIE
WHERE release_date >= DATE '2014-01-01'
AND release_date < DATE '2015-01-01';


-- 19. Display songs matching a movie's moods.
SELECT DISTINCT
    m.movie_title,
    s.song_title,
    s.artist_name
FROM MOVIE m
JOIN MOVIE_MOOD mm
    ON m.movie_ID = mm.movie_ID
JOIN SONG_MOOD sm
    ON mm.mood_ID = sm.mood_ID
JOIN MUSIC s
    ON sm.song_ID = s.song_ID
WHERE m.movie_title = 'Interstellar'
ORDER BY s.song_title;


-- 20. Display complete playlist details.
SELECT
    u.username,
    p.playlist_name,
    m.movie_title,
    p.preferred_genre,
    s.song_title,
    s.artist_name,
    ps.track_position,
    s.song_duration_seconds
FROM USER_ACCOUNT u
JOIN PLAYLIST p
    ON u.user_ID = p.user_ID
JOIN MOVIE m
    ON p.movie_ID = m.movie_ID
LEFT JOIN PLAYLIST_SONG ps
    ON p.playlist_ID = ps.playlist_ID
LEFT JOIN MUSIC s
    ON ps.song_ID = s.song_ID
ORDER BY p.playlist_name, ps.track_position;
