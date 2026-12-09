
-- AWE: Create Indexes

-- MOVIE indexes
CREATE INDEX idx_movie_title
ON MOVIE(movie_title);

CREATE INDEX idx_movie_genre
ON MOVIE(genre);

-- MUSIC indexes
CREATE INDEX idx_music_title
ON MUSIC(song_title);

CREATE INDEX idx_music_genre
ON MUSIC(genre);

CREATE INDEX idx_music_artist
ON MUSIC(artist_name);

-- PLAYLIST indexes
CREATE INDEX idx_playlist_user
ON PLAYLIST(user_ID);

CREATE INDEX idx_playlist_movie
ON PLAYLIST(movie_ID);

-- Junction table indexes
CREATE INDEX idx_ps_song
ON PLAYLIST_SONG(song_ID);

CREATE INDEX idx_ms_song
ON MOVIE_SOUNDTRACK(song_ID);

CREATE INDEX idx_mm_mood
ON MOVIE_MOOD(mood_ID);

CREATE INDEX idx_sm_mood
ON SONG_MOOD(mood_ID);
