-- Enable vector extension
CREATE EXTENSION IF NOT EXISTS vector;

-- =======================================
--  Table app_user
-- =======================================
CREATE TABLE IF NOT EXISTS app_user (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL
);

-- =======================================
--  Table room
-- =======================================
CREATE TABLE IF NOT EXISTS room (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    user_id INT REFERENCES app_user(id)  -- each room belongs to a user
);

-- =======================================
--  Table person
-- =======================================
CREATE TABLE IF NOT EXISTS person (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    facial_vector VECTOR(128),
    photo_url TEXT,
    email TEXT NOT NULL,
    room_id INT REFERENCES room(id),  -- room the person belongs to
    user_id INT REFERENCES app_user(id),
    CONSTRAINT unique_email_room UNIQUE(email, room_id)  -- prevent duplicate registration in the same room
);

-- =======================================
--  Table access_log
-- =======================================
CREATE TABLE IF NOT EXISTS access_log (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    person_name TEXT NOT NULL,
    room_name TEXT NOT NULL,
    authorized TEXT NOT NULL,
    access_time TIMESTAMPTZ DEFAULT NOW()
);
