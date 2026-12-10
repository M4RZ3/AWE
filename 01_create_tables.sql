-- AWE: Create Tables
-- Constraints will be added separately using ALTER TABLE.

-- 1. USER_ACCOUNT
CREATE TABLE USER_ACCOUNT (
    user_ID NUMBER,
    username VARCHAR2(50),
    email VARCHAR2(100)
);

-- 2. MOVIE
CREATE TABLE MOVIE (
    movie_ID NUMBER,
    movie_title VARCHAR2(150),
    movie_director VARCHAR2(100),
    movie_min NUMBER,
    release_date DATE,
    genre VARCHAR2(50),
    movie_rating NUMBER(3,1)
);

-- 3. MUSIC
CREATE TABLE MUSIC (
    song_ID NUMBER,
    song_title VARCHAR2(150),
    artist_name VARCHAR2(100),
    song_duration_seconds NUMBER,
    release_date DATE,
    genre VARCHAR2(50),
    spotify_url VARCHAR2(500),
    youtube_url VARCHAR2(500)
);

-- 4. MOOD
CREATE TABLE MOOD (
    mood_ID NUMBER,
    mood_name VARCHAR2(50)
);

-- 5. PLAYLIST
CREATE TABLE PLAYLIST (
    playlist_ID NUMBER,
    playlist_name VARCHAR2(100),
    user_ID NUMBER,
    movie_ID NUMBER,
    preferred_genre VARCHAR2(50),
    created_date DATE DEFAULT SYSDATE
);

-- 6. PLAYLIST_SONG
CREATE TABLE PLAYLIST_SONG (
    playlist_ID NUMBER,
    song_ID NUMBER,
    track_position NUMBER
);

-- 7. MOVIE_SOUNDTRACK
CREATE TABLE MOVIE_SOUNDTRACK (
    movie_ID NUMBER,
    song_ID NUMBER
);

-- 8. MOVIE_MOOD
CREATE TABLE MOVIE_MOOD (
    movie_ID NUMBER,
    mood_ID NUMBER,
    mood_score NUMBER(5,2)
);

-- 9. SONG_MOOD
CREATE TABLE SONG_MOOD (
    song_ID NUMBER,
    mood_ID NUMBER,
    mood_score NUMBER(5,2)
);