# Cyber Security Lab

An intentionally vulnerable PHP/MySQL lab for learning common web attacks (SQL injection, XSS, CSRF) and their defenses.

> **Disclaimer:** This project is intentionally vulnerable and for educational use only. Run it only in a local or isolated environment (for example, a local VM). Never deploy it publicly, and never attack real systems or systems you do not own. See [SECURITY.md](SECURITY.md).

## What this repository contains

- `attandance-sys/attendance-ms/` — a faculty attendance management app (PHP/MySQL) with intentionally vulnerable login code for lab practice.
- `attandance-sys/attacker/` — attacker-side helper pages used in the lab exercises.
- `profile.php` and `sheet.php` — standalone PHP lab pages at the repository root.
- `labproject.zip` and `attandance-sys.zip` — archived snapshots of the lab projects.
- `config.example.php` — example database configuration with placeholders.

Note: the folder name `attandance-sys` is misspelled; the spelling is kept for now so existing links and paths do not break.

## Prerequisites

- PHP 8.x
- MySQL or MariaDB
- Apache, or the PHP built-in server (XAMPP/LAMPP also works)

## Setup

1. Clone this repository into your local web root (or any local folder if you use the PHP built-in server).
2. Start MySQL/MariaDB and create the lab database and a local database user with your own password:

   ```sql
   CREATE DATABASE IF NOT EXISTS cyber_lab;
   CREATE USER 'your_db_user'@'localhost' IDENTIFIED BY 'your_db_password';
   GRANT ALL PRIVILEGES ON cyber_lab.* TO 'your_db_user'@'localhost';
   FLUSH PRIVILEGES;
   USE cyber_lab;
   ```

3. Create the tables:

   ```sql
   CREATE TABLE users (
       id INT AUTO_INCREMENT PRIMARY KEY,
       username VARCHAR(50) NOT NULL UNIQUE,
       password VARCHAR(255) NOT NULL
   );

   CREATE TABLE posts (
       id INT AUTO_INCREMENT PRIMARY KEY,
       user_id INT NOT NULL,
       content TEXT NOT NULL,
       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
       FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
   );

   CREATE TABLE comments (
       id INT AUTO_INCREMENT PRIMARY KEY,
       post_id INT NOT NULL,
       user_id INT NOT NULL,
       content TEXT NOT NULL,
       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
       FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE,
       FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
   );
   ```

4. Seed sample users first, so the foreign keys in the sample posts and comments pass. Use your own local passwords — the values below are placeholders:

   ```sql
   INSERT INTO users (id, username, password) VALUES
       (1, 'alice', 'change-me'),
       (2, 'bob', 'change-me');
   ```

5. Seed sample posts and comments:

   ```sql
   INSERT INTO posts (id, user_id, content) VALUES
       (1, 1, 'Hello, this is a sample post for the lab.');

   INSERT INTO comments (post_id, user_id, content) VALUES
       (1, 2, 'Sample comment for testing.');
   ```

6. Configure database credentials locally — never commit real credentials. Copy `config.example.php` to a local untracked `config.php`, or set the `DB_USER` and `DB_PASS` environment variables used by `attandance-sys/attendance-ms/db.php`.
7. If (and only if) an uploads folder needs to be writable, give the web-server user write access to that folder only, with least-privilege permissions. Do not make the whole project world-writable.
8. Start the server. With the PHP built-in server, for example:

   ```bash
   php -S localhost:8000
   ```

9. Verify the setup: open the local URL (for example `http://localhost:8000/attandance-sys/attendance-ms/login.php`) and confirm the login page loads.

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
├── attandance-sys/
│   ├── attendance-ms/      # attendance app (login, dashboard, db connection)
│   └── attacker/           # attacker-side lab helper pages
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
