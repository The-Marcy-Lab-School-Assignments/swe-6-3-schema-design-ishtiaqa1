-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: [Replace this with the letter and name of your scenario]
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================

DROP DATABASE IF EXISTS music_db;
CREATE DATABASE music_db;
\c music_db;

-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================

DROP TABLE IF EXISTS playlist_songs;
DROP TABLE IF EXISTS songs;
DROP TABLE IF EXISTS playlists;
DROP TABLE IF EXISTS artists;
DROP TABLE IF EXISTS users;

-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================

CREATE TABLE artists (
    artist_id   SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    genre       VARCHAR(50)
);

CREATE TABLE users (
    user_id     SERIAL PRIMARY KEY,
    username    VARCHAR(50) NOT NULL,
    email       VARCHAR(100)
);

CREATE TABLE songs (
    song_id     SERIAL PRIMARY KEY,
    title       VARCHAR(100) NOT NULL,
    duration    INT,
    artist_id   INT REFERENCES artists(artist_id)
);

CREATE TABLE playlists (
    playlist_id SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    user_id     INT REFERENCES users(user_id)
);

CREATE TABLE playlist_songs (
    playlist_song_id  SERIAL PRIMARY KEY,
    playlist_id       INT REFERENCES playlists(playlist_id),
    song_id           INT REFERENCES songs(song_id),
    UNIQUE (playlist_id, song_id)
);

-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================

INSERT INTO artists (name, genre) VALUES
    ('Kendrick Lamar', 'Hip-Hop'),
    ('Mitski',         'Indie Rock'),
    ('Parcels',        'Funk Pop');

INSERT INTO users (username, email) VALUES
    ('nova_ears',    'nova@email.com'),
    ('basshead99',   'bass@email.com'),
    ('quietlistener','quiet@email.com');

INSERT INTO songs (title, duration, artist_id) VALUES
    ('HUMBLE.',         177, 1),
    ('Money Trees',     386, 1),
    ('Nobody',          194, 2),
    ('Washing Machine Heart', 213, 2),
    ('Overnight',       370, 3),
    ('Lightenup',       295, 3);

INSERT INTO playlists (name, user_id) VALUES
    ('Morning Commute', 1),
    ('Late Night',      2),
    ('Focus Mode',      3);

INSERT INTO playlist_songs (playlist_id, song_id) VALUES
    (1, 1),
    (1, 5),
    (2, 3),
    (2, 4),
    (2, 6),
    (3, 2),
    (3, 5);
