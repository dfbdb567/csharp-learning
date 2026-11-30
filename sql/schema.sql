CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE users (
    id       SERIAL PRIMARY KEY,
    name     TEXT NOT NULL,
    email    TEXT NOT NULL UNIQUE,
    password TEXT
);

CREATE TABLE todos (
    id        SERIAL PRIMARY KEY,
    title     TEXT NOT NULL,
    is_done   BOOLEAN NOT NULL DEFAULT false,
    is_urgent BOOLEAN NOT NULL DEFAULT false,
    user_id   INTEGER REFERENCES users(id)
);
