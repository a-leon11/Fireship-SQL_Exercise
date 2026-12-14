# Fireship-SQL-Exercise

My first MySQL exercise, built while following Fireship's SQL tutorial. It models a tiny
room-rental site with three tables (users, rooms and bookings), loads a few sample rows
and practices the basics: filtering, inner and left joins, and joining bookings back to
the rooms and guests they belong to.

It's small on purpose. This is where I started with SQL; my bigger SQL work is in
[FleetAudit](https://github.com/a-leon11/FleetAudit).

## What's inside

| File | What it does |
|---|---|
| `schema.sql` | Creates the `Users`, `Rooms` and `Bookings` tables, with primary keys, foreign keys and an index on email |
| `data.sql` | Inserts four users, four rooms and two bookings |
| `queries.sql` | Practice queries: `SELECT` with `WHERE` and `LIKE`, `INNER JOIN`, `LEFT JOIN`, column aliases, and two booking lookups |
| `run_all.sql` | Runs the three files above in order |

## The schema

```
Users (id, email, bio, country)
  │
  ├── Rooms (id, street, owner_id → Users.id)
  │
  └── Bookings (id, guest_id → Users.id, room_id → Rooms.id, check_in)
```

A user can own rooms and can also book rooms as a guest, so `Bookings` points back at
`Users` and at `Rooms`.

## Run it

You need [MySQL](https://dev.mysql.com/downloads/) 8. From the repository folder:

```bash
mysql -u root -p
```

```sql
CREATE DATABASE fireship_exercise;
USE fireship_exercise;
source run_all.sql
```

`source` works in both macOS/Linux terminals and Windows PowerShell, unlike `<`
redirection.

## What I practiced

- Designing tables with primary and foreign keys
- The difference between `INNER JOIN` (only users who own a room) and `LEFT JOIN` (every
  user, with empty room columns for those who don't)
- Renaming columns with `AS` when two tables both have an `id`
- Indexing a column that gets searched often (`email`)

## Credit

The table design and queries follow [Fireship's SQL tutorial](https://www.youtube.com/@Fireship).

## License

[MIT](LICENSE)
