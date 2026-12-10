
-- AWE: Insert Sample Data

-- USERS
INSERT INTO USER_ACCOUNT (user_ID, username, email)
VALUES (user_seq.NEXTVAL, 'Alex', 'alex@example.com');

INSERT INTO USER_ACCOUNT (user_ID, username, email)
VALUES (user_seq.NEXTVAL, 'Jordan', 'jordan@example.com');


-- MOVIES
INSERT INTO MOVIE
(movie_ID, movie_title, movie_director, movie_min,
 release_date, genre, movie_rating)
VALUES
(movie_seq.NEXTVAL, 'Interstellar', 'Christopher Nolan',
 169, DATE '2014-11-07', 'Science Fiction', 8.7);

INSERT INTO MOVIE
(movie_ID, movie_title, movie_director, movie_min,
 release_date, genre, movie_rating)
VALUES
(movie_seq.NEXTVAL, 'The Dark Knight', 'Christopher Nolan',
 152, DATE '2008-07-18', 'Action', 9.0);

INSERT INTO MOVIE
(movie_ID, movie_title, movie_director, movie_min,
 release_date, genre, movie_rating)
VALUES
(movie_seq.NEXTVAL, 'La La Land', 'Damien Chazelle',
 128, DATE '2016-12-09', 'Romance', 8.0);


-- MOODS
INSERT INTO MOOD (mood_ID, mood_name)
VALUES (mood_seq.NEXTVAL, 'Atmospheric');

INSERT INTO MOOD (mood_ID, mood_name)
VALUES (mood_seq.NEXTVAL, 'Emotional');

INSERT INTO MOOD (mood_ID, mood_name)
VALUES (mood_seq.NEXTVAL, 'Suspenseful');

INSERT INTO MOOD (mood_ID, mood_name)
VALUES (mood_seq.NEXTVAL, 'Intense');

INSERT INTO MOOD (mood_ID, mood_name)
VALUES (mood_seq.NEXTVAL, 'Romantic');

INSERT INTO MOOD (mood_ID, mood_name)
VALUES (mood_seq.NEXTVAL, 'Uplifting');

INSERT INTO MOOD (mood_ID, mood_name)
VALUES (mood_seq.NEXTVAL, 'Nostalgic');


-- MUSIC
INSERT INTO MUSIC
(song_ID, song_title, artist_name, song_duration_seconds,
 release_date, genre, spotify_url, youtube_url)
VALUES
(music_seq.NEXTVAL, 'Cornfield Chase', 'Hans Zimmer',
 122, DATE '2014-11-17', 'Soundtrack', NULL, NULL);

INSERT INTO MUSIC
(song_ID, song_title, artist_name, song_duration_seconds,
 release_date, genre, spotify_url, youtube_url)
VALUES
(music_seq.NEXTVAL, 'Stay', 'Hans Zimmer',
 387, DATE '2014-11-17', 'Soundtrack', NULL, NULL);

INSERT INTO MUSIC
(song_ID, song_title, artist_name, song_duration_seconds,
 release_date, genre, spotify_url, youtube_url)
VALUES
(music_seq.NEXTVAL, 'Time', 'Hans Zimmer',
 275, DATE '2010-07-12', 'Soundtrack', NULL, NULL);

INSERT INTO MUSIC
(song_ID, song_title, artist_name, song_duration_seconds,
 release_date, genre, spotify_url, youtube_url)
VALUES
(music_seq.NEXTVAL, 'Why So Serious?', 'Hans Zimmer',
 558, DATE '2008-07-15', 'Soundtrack', NULL, NULL);

INSERT INTO MUSIC
(song_ID, song_title, artist_name, song_duration_seconds,
 release_date, genre, spotify_url, youtube_url)
VALUES
(music_seq.NEXTVAL, 'The Plan', 'Trent Reznor and Atticus Ross',
 275, DATE '2020-08-28', 'Electronic', NULL, NULL);

INSERT INTO MUSIC
(song_ID, song_title, artist_name, song_duration_seconds,
 release_date, genre, spotify_url, youtube_url)
VALUES
(music_seq.NEXTVAL, 'Experience', 'Ludovico Einaudi',
 356, DATE '2013-11-15', 'Classical', NULL, NULL);

INSERT INTO MUSIC
(song_ID, song_title, artist_name, song_duration_seconds,
 release_date, genre, spotify_url, youtube_url)
VALUES
(music_seq.NEXTVAL, 'City of Stars', 'Ryan Gosling and Emma Stone',
 138, DATE '2016-12-09', 'Soundtrack', NULL, NULL);

INSERT INTO MUSIC
(song_ID, song_title, artist_name, song_duration_seconds,
 release_date, genre, spotify_url, youtube_url)
VALUES
(music_seq.NEXTVAL, 'Another Day of Sun', 'La La Land Cast',
 224, DATE '2016-12-09', 'Soundtrack', NULL, NULL);

INSERT INTO MUSIC
(song_ID, song_title, artist_name, song_duration_seconds,
 release_date, genre, spotify_url, youtube_url)
VALUES
(music_seq.NEXTVAL, 'Midnight City', 'M83',
 244, DATE '2011-10-18', 'Electronic', NULL, NULL);

INSERT INTO MUSIC
(song_ID, song_title, artist_name, song_duration_seconds,
 release_date, genre, spotify_url, youtube_url)
VALUES
(music_seq.NEXTVAL, 'Intro', 'The xx',
 129, DATE '2009-08-14', 'Indie', NULL, NULL);


-- MOVIE_SOUNDTRACK
INSERT INTO MOVIE_SOUNDTRACK (movie_ID, song_ID)
SELECT m.movie_ID, s.song_ID
FROM MOVIE m CROSS JOIN MUSIC s
WHERE m.movie_title = 'Interstellar'
AND s.song_title IN ('Cornfield Chase', 'Stay', 'Time');

INSERT INTO MOVIE_SOUNDTRACK (movie_ID, song_ID)
SELECT m.movie_ID, s.song_ID
FROM MOVIE m CROSS JOIN MUSIC s
WHERE m.movie_title = 'The Dark Knight'
AND s.song_title = 'Why So Serious?';

INSERT INTO MOVIE_SOUNDTRACK (movie_ID, song_ID)
SELECT m.movie_ID, s.song_ID
FROM MOVIE m CROSS JOIN MUSIC s
WHERE m.movie_title = 'La La Land'
AND s.song_title IN ('City of Stars', 'Another Day of Sun');


-- MOVIE_MOOD
INSERT INTO MOVIE_MOOD (movie_ID, mood_ID, mood_score)
SELECT m.movie_ID, d.mood_ID, x.mood_score
FROM MOVIE m
CROSS JOIN (
    SELECT 'Atmospheric' AS mood_name, 95 AS mood_score FROM DUAL
    UNION ALL SELECT 'Emotional', 90 FROM DUAL
    UNION ALL SELECT 'Intense', 75 FROM DUAL
) x
JOIN MOOD d ON d.mood_name = x.mood_name
WHERE m.movie_title = 'Interstellar';

INSERT INTO MOVIE_MOOD (movie_ID, mood_ID, mood_score)
SELECT m.movie_ID, d.mood_ID, x.mood_score
FROM MOVIE m
CROSS JOIN (
    SELECT 'Suspenseful' AS mood_name, 95 AS mood_score FROM DUAL
    UNION ALL SELECT 'Intense', 100 FROM DUAL
    UNION ALL SELECT 'Atmospheric', 80 FROM DUAL
) x
JOIN MOOD d ON d.mood_name = x.mood_name
WHERE m.movie_title = 'The Dark Knight';

INSERT INTO MOVIE_MOOD (movie_ID, mood_ID, mood_score)
SELECT m.movie_ID, d.mood_ID, x.mood_score
FROM MOVIE m
CROSS JOIN (
    SELECT 'Romantic' AS mood_name, 100 AS mood_score FROM DUAL
    UNION ALL SELECT 'Uplifting', 90 FROM DUAL
    UNION ALL SELECT 'Nostalgic', 85 FROM DUAL
) x
JOIN MOOD d ON d.mood_name = x.mood_name
WHERE m.movie_title = 'La La Land';


-- SONG_MOOD
INSERT INTO SONG_MOOD (song_ID, mood_ID, mood_score)
SELECT s.song_ID, d.mood_ID, x.mood_score
FROM MUSIC s
CROSS JOIN (
    SELECT 'Atmospheric' AS mood_name, 95 AS mood_score FROM DUAL
    UNION ALL SELECT 'Emotional', 85 FROM DUAL
    UNION ALL SELECT 'Intense', 70 FROM DUAL
) x
JOIN MOOD d ON d.mood_name = x.mood_name
WHERE s.song_title = 'Cornfield Chase';

INSERT INTO SONG_MOOD (song_ID, mood_ID, mood_score)
SELECT s.song_ID, d.mood_ID, x.mood_score
FROM MUSIC s
CROSS JOIN (
    SELECT 'Atmospheric' AS mood_name, 90 AS mood_score FROM DUAL
    UNION ALL SELECT 'Emotional', 100 FROM DUAL
) x
JOIN MOOD d ON d.mood_name = x.mood_name
WHERE s.song_title = 'Stay';

INSERT INTO SONG_MOOD (song_ID, mood_ID, mood_score)
SELECT s.song_ID, d.mood_ID, x.mood_score
FROM MUSIC s
CROSS JOIN (
    SELECT 'Atmospheric' AS mood_name, 90 AS mood_score FROM DUAL
    UNION ALL SELECT 'Emotional', 95 FROM DUAL
    UNION ALL SELECT 'Nostalgic', 80 FROM DUAL
) x
JOIN MOOD d ON d.mood_name = x.mood_name
WHERE s.song_title = 'Time';

INSERT INTO SONG_MOOD (song_ID, mood_ID, mood_score)
SELECT s.song_ID, d.mood_ID, x.mood_score
FROM MUSIC s
CROSS JOIN (
    SELECT 'Suspenseful' AS mood_name, 100 AS mood_score FROM DUAL
    UNION ALL SELECT 'Intense', 100 FROM DUAL
    UNION ALL SELECT 'Atmospheric', 90 FROM DUAL
) x
JOIN MOOD d ON d.mood_name = x.mood_name
WHERE s.song_title = 'Why So Serious?';

INSERT INTO SONG_MOOD (song_ID, mood_ID, mood_score)
SELECT s.song_ID, d.mood_ID, x.mood_score
FROM MUSIC s
CROSS JOIN (
    SELECT 'Atmospheric' AS mood_name, 95 AS mood_score FROM DUAL
    UNION ALL SELECT 'Emotional', 90 FROM DUAL
) x
JOIN MOOD d ON d.mood_name = x.mood_name
WHERE s.song_title = 'The Plan';

INSERT INTO SONG_MOOD (song_ID, mood_ID, mood_score)
SELECT s.song_ID, d.mood_ID, x.mood_score
FROM MUSIC s
CROSS JOIN (
    SELECT 'Emotional' AS mood_name, 95 AS mood_score FROM DUAL
    UNION ALL SELECT 'Nostalgic', 90 FROM DUAL
    UNION ALL SELECT 'Uplifting', 75 FROM DUAL
) x
JOIN MOOD d ON d.mood_name = x.mood_name
WHERE s.song_title = 'Experience';

INSERT INTO SONG_MOOD (song_ID, mood_ID, mood_score)
SELECT s.song_ID, d.mood_ID, x.mood_score
FROM MUSIC s
CROSS JOIN (
    SELECT 'Romantic' AS mood_name, 100 AS mood_score FROM DUAL
    UNION ALL SELECT 'Nostalgic', 90 FROM DUAL
    UNION ALL SELECT 'Uplifting', 85 FROM DUAL
) x
JOIN MOOD d ON d.mood_name = x.mood_name
WHERE s.song_title = 'City of Stars';

INSERT INTO SONG_MOOD (song_ID, mood_ID, mood_score)
SELECT s.song_ID, d.mood_ID, x.mood_score
FROM MUSIC s
CROSS JOIN (
    SELECT 'Uplifting' AS mood_name, 100 AS mood_score FROM DUAL
    UNION ALL SELECT 'Romantic', 75 FROM DUAL
) x
JOIN MOOD d ON d.mood_name = x.mood_name
WHERE s.song_title = 'Another Day of Sun';

INSERT INTO SONG_MOOD (song_ID, mood_ID, mood_score)
SELECT s.song_ID, d.mood_ID, x.mood_score
FROM MUSIC s
CROSS JOIN (
    SELECT 'Atmospheric' AS mood_name, 95 AS mood_score FROM DUAL
    UNION ALL SELECT 'Intense', 80 FROM DUAL
) x
JOIN MOOD d ON d.mood_name = x.mood_name
WHERE s.song_title = 'Midnight City';

INSERT INTO SONG_MOOD (song_ID, mood_ID, mood_score)
SELECT s.song_ID, d.mood_ID, x.mood_score
FROM MUSIC s
CROSS JOIN (
    SELECT 'Atmospheric' AS mood_name, 90 AS mood_score FROM DUAL
    UNION ALL SELECT 'Nostalgic', 85 FROM DUAL
) x
JOIN MOOD d ON d.mood_name = x.mood_name
WHERE s.song_title = 'Intro';


-- PLAYLISTS
INSERT INTO PLAYLIST
(playlist_ID, playlist_name, user_ID, movie_ID, preferred_genre)
SELECT playlist_seq.NEXTVAL, 'Interstellar Inspired',
       u.user_ID, m.movie_ID, 'Electronic'
FROM USER_ACCOUNT u
CROSS JOIN MOVIE m
WHERE u.username = 'Alex'
AND m.movie_title = 'Interstellar';

INSERT INTO PLAYLIST
(playlist_ID, playlist_name, user_ID, movie_ID, preferred_genre)
SELECT playlist_seq.NEXTVAL, 'La La Land Favorites',
       u.user_ID, m.movie_ID, 'Soundtrack'
FROM USER_ACCOUNT u
CROSS JOIN MOVIE m
WHERE u.username = 'Jordan'
AND m.movie_title = 'La La Land';


-- PLAYLIST_SONG
INSERT INTO PLAYLIST_SONG (playlist_ID, song_ID, track_position)
SELECT p.playlist_ID, s.song_ID, 1
FROM PLAYLIST p
CROSS JOIN MUSIC s
WHERE p.playlist_name = 'Interstellar Inspired'
AND s.song_title = 'The Plan';

INSERT INTO PLAYLIST_SONG (playlist_ID, song_ID, track_position)
SELECT p.playlist_ID, s.song_ID, 2
FROM PLAYLIST p
CROSS JOIN MUSIC s
WHERE p.playlist_name = 'Interstellar Inspired'
AND s.song_title = 'Midnight City';

INSERT INTO PLAYLIST_SONG (playlist_ID, song_ID, track_position)
SELECT p.playlist_ID, s.song_ID, 1
FROM PLAYLIST p
CROSS JOIN MUSIC s
WHERE p.playlist_name = 'La La Land Favorites'
AND s.song_title = 'City of Stars';

INSERT INTO PLAYLIST_SONG (playlist_ID, song_ID, track_position)
SELECT p.playlist_ID, s.song_ID, 2
FROM PLAYLIST p
CROSS JOIN MUSIC s
WHERE p.playlist_name = 'La La Land Favorites'
AND s.song_title = 'Another Day of Sun';


COMMIT;
