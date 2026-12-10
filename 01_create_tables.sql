
-- AWE: Create Tables

-- 1. USER_ACCOUNT
CREATE TABLE USER_ACCOUNT (
    user_ID NUMBER PRIMARY KEY,
    username VARCHAR2(50) NOT NULL UNIQUE,
    email VARCHAR2(100) NOT NULL UNIQUE
);

-- 2. MOVIE
CREATE TABLE MOVIE (
    movie_ID NUMBER PRIMARY KEY,
    movie_title VARCHAR2(150) NOT NULL,
    movie_director VARCHAR2(100),
    movie_min NUMBER,
    release_date DATE,
    genre VARCHAR2(50) NOT NULL,
    movie_rating NUMBER(3,1),

    CONSTRAINT chk_movie_min
        CHECK (movie_min > 0),

    CONSTRAINT chk_movie_rating
        CHECK (movie_rating BETWEEN 0 AND 10)
);

-- 3. MUSIC
CREATE TABLE MUSIC (
    song_ID NUMBER PRIMARY KEY,
    song_title VARCHAR2(150) NOT NULL,
    artist_name VARCHAR2(100) NOT NULL,
    song_duration_seconds NUMBER,
    release_date DATE,
    genre VARCHAR2(50) NOT NULL,
    spotify_url VARCHAR2(500),
    youtube_url VARCHAR2(500),

    CONSTRAINT chk_song_duration
        CHECK (song_duration_seconds > 0)
);

-- 4. MOOD
CREATE TABLE MOOD (
    mood_ID NUMBER PRIMARY KEY,
    mood_name VARCHAR2(50) NOT NULL UNIQUE
);

-- 5. PLAYLIST
CREATE TABLE PLAYLIST (
    playlist_ID NUMBER PRIMARY KEY,
    playlist_name VARCHAR2(100) NOT NULL,
    user_ID NUMBER NOT NULL,
    movie_ID NUMBER NOT NULL,
    preferred_genre VARCHAR2(50) NOT NULL,
    created_date DATE DEFAULT SYSDATE NOT NULL,

    CONSTRAINT fk_playlist_user
        FOREIGN KEY (user_ID)
        REFERENCES USER_ACCOUNT(user_ID),

    CONSTRAINT fk_playlist_movie
        FOREIGN KEY (movie_ID)
        REFERENCES MOVIE(movie_ID)
);

-- 6. PLAYLIST_SONG
CREATE TABLE PLAYLIST_SONG (
    playlist_ID NUMBER NOT NULL,
    song_ID NUMBER NOT NULL,
    track_position NUMBER NOT NULL,

    CONSTRAINT pk_playlist_song
        PRIMARY KEY (playlist_ID, song_ID),

    CONSTRAINT fk_ps_playlist
        FOREIGN KEY (playlist_ID)
        REFERENCES PLAYLIST(playlist_ID),

    CONSTRAINT fk_ps_song
        FOREIGN KEY (song_ID)
        REFERENCES MUSIC(song_ID),

    CONSTRAINT chk_track_position
        CHECK (track_position > 0),

    CONSTRAINT uq_playlist_position
        UNIQUE (playlist_ID, track_position)
);

-- 7. MOVIE_SOUNDTRACK
CREATE TABLE MOVIE_SOUNDTRACK (
    movie_ID NUMBER NOT NULL,
    song_ID NUMBER NOT NULL,

    CONSTRAINT pk_movie_soundtrack
        PRIMARY KEY (movie_ID, song_ID),

    CONSTRAINT fk_ms_movie
        FOREIGN KEY (movie_ID)
        REFERENCES MOVIE(movie_ID),

    CONSTRAINT fk_ms_song
        FOREIGN KEY (song_ID)
        REFERENCES MUSIC(song_ID)
);

-- 8. MOVIE_MOOD
CREATE TABLE MOVIE_MOOD (
    movie_ID NUMBER NOT NULL,
    mood_ID NUMBER NOT NULL,
    mood_score NUMBER(5,2),

    CONSTRAINT pk_movie_mood
        PRIMARY KEY (movie_ID, mood_ID),

    CONSTRAINT fk_mm_movie
        FOREIGN KEY (movie_ID)
        REFERENCES MOVIE(movie_ID),

    CONSTRAINT fk_mm_mood
        FOREIGN KEY (mood_ID)
        REFERENCES MOOD(mood_ID),

    CONSTRAINT chk_movie_mood_score
        CHECK (mood_score BETWEEN 0 AND 100)
);

-- 9. SONG_MOOD
CREATE TABLE SONG_MOOD (
    song_ID NUMBER NOT NULL,
    mood_ID NUMBER NOT NULL,
    mood_score NUMBER(5,2),

    CONSTRAINT pk_song_mood
        PRIMARY KEY (song_ID, mood_ID),

    CONSTRAINT fk_sm_song
        FOREIGN KEY (song_ID)
        REFERENCES MUSIC(song_ID),

    CONSTRAINT fk_sm_mood
        FOREIGN KEY (mood_ID)
        REFERENCES MOOD(mood_ID),

    CONSTRAINT chk_song_mood_score
        CHECK (mood_score BETWEEN 0 AND 100)
);
