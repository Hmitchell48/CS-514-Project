-- Open play: lets a student mark a reservation as open to others, and lets
-- other students join it. Adds to an existing database without touching its
-- data; every existing reservation becomes private.
--
-- Run once against the deployed database:
--   npm run db:migrate:remote
-- schema.sql already includes these changes, so a database created from it
-- (or reset with db:schema:*) doesn't need this file.

ALTER TABLE reservations ADD COLUMN visibility TEXT NOT NULL DEFAULT 'private'
  CHECK (visibility IN ('private', 'open'));

CREATE TABLE reservation_joins (
  join_id        INTEGER PRIMARY KEY AUTOINCREMENT,
  reservation_id INTEGER NOT NULL REFERENCES reservations (reservation_id) ON DELETE CASCADE,
  user_id        INTEGER NOT NULL REFERENCES users (user_id),
  joined_at      TEXT    NOT NULL DEFAULT (strftime('%Y-%m-%d %H:%M', 'now')),
  UNIQUE (reservation_id, user_id)
);

CREATE INDEX reservation_joins_user ON reservation_joins (user_id);
