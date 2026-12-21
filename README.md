# Cyber Security Lab

An intentionally vulnerable PHP/MySQL lab for learning common web attacks (SQL injection, XSS, CSRF) and their defenses.

> **Disclaimer:** This project is intentionally vulnerable and for educational use only. Run it only in a local or isolated environment (for example, a local VM). Never deploy it publicly, and never attack real systems or systems you do not own. See [SECURITY.md](SECURITY.md).

> **Split into separate repos:** [mysocial-web-security-lab](https://github.com/rymonindra/mysocial-web-security-lab) and [faculty-attendance-web-security-lab](https://github.com/rymonindra/faculty-attendance-web-security-lab). This repository is kept as the original collection/archive.

## What this repository contains

- `mysocial/` — a small social network lab app (register, login, posts, comments, likes, search, profile) with intentionally vulnerable code for practice.
- `attandance-sys/attendance-ms/` — a faculty attendance management app (PHP/MySQL) with intentionally vulnerable login code for lab practice.
- `attandance-sys/attacker/` — attacker-side helper pages used in the lab exercises.
- `profile.php` and `sheet.php` — standalone PHP lab pages at the repository root.
- `labproject.zip` and `attandance-sys.zip` — archived snapshots of the lab projects.
- `schema.sql` — tested database schema and seed data for both apps.
- `db.php` — database connection for the root lab pages (credentials from environment variables).
- `config.example.php` — example database configuration with placeholders.

Note: the folder name `attandance-sys` is misspelled; the spelling is kept for now so existing links and paths do not break.

## Prerequisites

- PHP 8.x
- MySQL or MariaDB
- Apache, or the PHP built-in server (XAMPP/LAMPP also works)

## Setup

1. Clone this repository into your local web root (or any local folder if you use the PHP built-in server).
2. Start MySQL/MariaDB and create a local database user with your own password:

   ```sql
   CREATE USER 'your_db_user'@'localhost' IDENTIFIED BY 'your_db_password';
   GRANT ALL PRIVILEGES ON cyber_lab.* TO 'your_db_user'@'localhost';
   FLUSH PRIVILEGES;
   ```

3. Import the tested schema and seed data (creates the `cyber_lab` database, all tables for both apps, and sample users/teacher/students with placeholder password `change-me`):

   ```bash
   mysql -u your_db_user -p < schema.sql
   ```

4. Configure database credentials locally — never commit real credentials. Set the `DB_USER` and `DB_PASS` environment variables used by the `db.php` files, or copy `config.example.php` to a local untracked `config.php` for reference.
5. If (and only if) an uploads folder needs to be writable, give the web-server user write access to that folder only, with least-privilege permissions. Do not make the whole project world-writable.
6. Start the server with the credentials in the environment. With the PHP built-in server, for example:

   ```bash
   DB_USER=your_db_user DB_PASS=your_db_password php -S localhost:8000
   ```

7. Verify the setup:
   - Social lab: open `http://localhost:8000/mysocial/login.php` and log in as `alice` / `change-me`.
   - Attendance app: open `http://localhost:8000/attandance-sys/attendance-ms/login.php` and log in as `teacher1` / `change-me`.

## Attack examples and defenses

These examples are generic and educational. Try them only against your own local lab.

### SQL injection

A classic authentication-bypass payload in a vulnerable login form:

```text
' OR '1'='1
```

Extracting data with `UNION SELECT` (example column names):

```text
' UNION SELECT 1, username, password FROM users -- 
```

**Defense:** use prepared statements with bound parameters, and never build SQL by concatenating user input.

### Cross-site scripting (XSS)

A basic reflected/stored XSS test payload:

```html
<script>alert('XSS')</script>
```

**Defense:** escape output with `htmlspecialchars()` (with `ENT_QUOTES` and UTF-8) before printing user input into HTML.

### Cross-site request forgery (CSRF)

A forged form on an attacker page that submits to the lab app using the victim's logged-in browser session.

**Defense:** require an unpredictable per-session CSRF token on every state-changing form and verify it on the server.

## Project structure

```text
cyber-security-lab/
├── mysocial/               # social network lab app
├── attandance-sys/
│   ├── attendance-ms/      # attendance app (login, dashboard, db connection)
│   └── attacker/           # attacker-side lab helper pages
├── schema.sql              # tested schema + seed data for both apps
├── db.php                  # DB connection for root lab pages (env credentials)
├── profile.php             # standalone lab page
├── sheet.php               # standalone lab page
├── labproject.zip          # archived lab snapshot
├── attandance-sys.zip      # archived lab snapshot
├── config.example.php      # example DB config (placeholders only)
├── SECURITY.md
├── LICENSE
└── README.md
```

## License

This project is licensed under the MIT License — see [LICENSE](LICENSE).
