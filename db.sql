-- Bookworm: database schema (PostgreSQL)
-- Parent tables are created first, so foreign keys can point to them.

-- 1. Users
CREATE TABLE users (
    id                  INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username            VARCHAR(50)  NOT NULL UNIQUE,
    email               VARCHAR(255) NOT NULL UNIQUE,
    password_hash       TEXT         NOT NULL,  -- never a plain password
    annual_reading_goal INTEGER CHECK (annual_reading_goal > 0),  -- optional
    created_at          TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);

-- 2. Books
CREATE TABLE books (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title       VARCHAR(255) NOT NULL,
    author      VARCHAR(255) NOT NULL,
    isbn        VARCHAR(13) UNIQUE,  -- optional: some books have none
    description TEXT,
    page_count  INTEGER NOT NULL CHECK (page_count > 0)
);

-- 3. Genres
CREATE TABLE genres (
    id   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

-- 4. Junction table: a book has many genres, a genre has many books
CREATE TABLE book_genres (
    book_id  INTEGER NOT NULL REFERENCES books(id)  ON DELETE CASCADE,
    genre_id INTEGER NOT NULL REFERENCES genres(id) ON DELETE CASCADE,
    PRIMARY KEY (book_id, genre_id)  -- stops the same pair twice
);

-- 5. A user's personal library
CREATE TABLE user_books (
    id             INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id        INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    book_id        INTEGER NOT NULL REFERENCES books(id) ON DELETE RESTRICT,
    status         VARCHAR(20) NOT NULL DEFAULT 'want_to_read'
                   CHECK (status IN ('want_to_read', 'currently_reading', 'completed')),
    current_page   INTEGER NOT NULL DEFAULT 0 CHECK (current_page >= 0),
    is_favorite    BOOLEAN NOT NULL DEFAULT FALSE,
    rating         INTEGER CHECK (rating BETWEEN 1 AND 5),
    review         TEXT,
    personal_notes TEXT,
    added_at       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (user_id, book_id)  -- a book appears once per library
);

-- 6. Reading sessions
-- Streaks are calculated from distinct session_date values, not stored.
CREATE TABLE reading_sessions (
    id            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_book_id  INTEGER NOT NULL REFERENCES user_books(id) ON DELETE CASCADE,
    pages_read    INTEGER NOT NULL CHECK (pages_read > 0),
    minutes_spent INTEGER CHECK (minutes_spent > 0),
    session_date  DATE NOT NULL DEFAULT CURRENT_DATE,
    notes         TEXT
);