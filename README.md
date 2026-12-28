# Bookworm

## Project Overview

Bookworm is a personal reading management platform. It helps book lovers, students and regular readers organize their books, follow their progress and build a steady reading habit.

## Planned Features

- **User management:** create an account and manage a profile.
- **Book discovery:** browse books by title, author and genre.
- **Personal library:** add books, mark favorites and set a status (Want to Read, Currently Reading, Completed).
- **Reading progress and history:** record sessions, and view history and streaks.
- **Reviews and notes:** rate books, write reviews and save private notes.

## Database Design

### Tables

| Table | Purpose |
|---|---|
| `users` | Accounts and annual reading goal |
| `books` | Book details |
| `genres` | Available genres |
| `book_genres` | Links books and genres |
| `user_books` | Each user's library, status, progress, rating and review |
| `reading_sessions` | Pages read, time spent and date |

### Relationships

- One user has many library entries (one-to-many).
- One book can be in many users' libraries (one-to-many).
- Books and genres are many-to-many, through `book_genres`.
- One library entry has many reading sessions (one-to-many).

### Constraints

- Usernames, emails, genre names and ISBNs cannot repeat.
- A user cannot add the same book twice.
- Status must be one of three values, and a rating must be from 1 to 5.
- Page counts, pages read and reading goals must be positive.

### Deleting records

- Deleting a user also deletes their library and sessions (`CASCADE`).
- A book that is in someone's library cannot be deleted (`RESTRICT`).

### Reading streaks

Streaks are calculated from distinct `session_date` values, so no counter is stored.

## How to Set Up the Database

1. Create an empty PostgreSQL database named `bookworm`.
2. Open the pgAdmin Query Tool for that database.
3. Open `db.sql` and run it.

## Verification

Run these in order on the new database.

**1. Valid insert (should succeed)**

```sql
INSERT INTO users (username, email, password_hash)
VALUES ('test_reader', 'reader@example.com', 'fake_hash');
```

Observed: _write your result here_

**2. Duplicate email (should fail)**

```sql
INSERT INTO users (username, email, password_hash)
VALUES ('second_reader', 'reader@example.com', 'fake_hash');
```

Observed: _write your result here_

**3. Missing title (should fail)**

```sql
INSERT INTO books (author, page_count) VALUES ('Test Author', 100);
```

Observed: _write your result here_

**4. Invalid foreign key (should fail)**

```sql
INSERT INTO user_books (user_id, book_id) VALUES (999, 999);
```

Observed: _write your result here_

## Future Development

Build an Express API for accounts, book search, library management, reading sessions and reviews.

## Author

_Your name_