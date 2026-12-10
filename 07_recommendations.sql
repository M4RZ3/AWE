
-- AWE: Music Recommendation Queries

-- 1. Recommend songs based on a movie's moods
--    and the user's preferred music genre.

SELECT
    s.song_title,
    s.artist_name,
    s.genre,
    ROUND(
        AVG(100 - ABS(mm.mood_score - sm.mood_score)),
        2
    ) AS match_score
FROM MOVIE m
JOIN MOVIE_MOOD mm
    ON m.movie_ID = mm.movie_ID
JOIN SONG_MOOD sm
    ON mm.mood_ID = sm.mood_ID
JOIN MUSIC s
    ON sm.song_ID = s.song_ID
WHERE m.movie_title = 'Interstellar'
AND s.genre = 'Electronic'
GROUP BY
    s.song_ID,
    s.song_title,
    s.artist_name,
    s.genre
ORDER BY match_score DESC;


-- 2. Display all moods associated with a movie.

SELECT
    m.movie_title,
    d.mood_name,
    mm.mood_score
FROM MOVIE m
JOIN MOVIE_MOOD mm
    ON m.movie_ID = mm.movie_ID
JOIN MOOD d
    ON mm.mood_ID = d.mood_ID
WHERE m.movie_title = 'Interstellar'
ORDER BY mm.mood_score DESC;


-- 3. Find songs that share moods with a selected movie.

SELECT DISTINCT
    s.song_title,
    s.artist_name,
    d.mood_name
FROM MOVIE m
JOIN MOVIE_MOOD mm
    ON m.movie_ID = mm.movie_ID
JOIN MOOD d
    ON mm.mood_ID = d.mood_ID
JOIN SONG_MOOD sm
    ON d.mood_ID = sm.mood_ID
JOIN MUSIC s
    ON sm.song_ID = s.song_ID
WHERE m.movie_title = 'Interstellar'
ORDER BY s.song_title;


-- 4. Recommend songs based on a playlist's movie
--    and preferred genre.

SELECT
    p.playlist_name,
    m.movie_title,
    s.song_title,
    s.artist_name,
    s.genre
FROM PLAYLIST p
JOIN MOVIE m
    ON p.movie_ID = m.movie_ID
JOIN MOVIE_MOOD mm
    ON m.movie_ID = mm.movie_ID
JOIN SONG_MOOD sm
    ON mm.mood_ID = sm.mood_ID
JOIN MUSIC s
    ON sm.song_ID = s.song_ID
WHERE p.playlist_name = 'Interstellar Inspired'
AND s.genre = p.preferred_genre
GROUP BY
    p.playlist_name,
    m.movie_title,
    s.song_title,
    s.artist_name,
    s.genre
ORDER BY s.song_title;
