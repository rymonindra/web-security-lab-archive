-- Cyber Security Lab database schema (tested locally with MariaDB 10.11 / PHP 8.3)
-- Educational lab only: run locally, never deploy publicly.
-- Seed passwords below are placeholders ('change-me'); change them locally.

CREATE DATABASE IF NOT EXISTS cyber_lab;
USE cyber_lab;

-- ===== Social network lab (mysocial/) =====
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    bio TEXT
);

CREATE TABLE IF NOT EXISTS posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    username VARCHAR(50) NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS comments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    post_id INT NOT NULL,
    username VARCHAR(50) NOT NULL,
    comment TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS likes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    post_id INT NOT NULL,
    user_id INT NOT NULL,
    UNIQUE KEY unique_like (post_id, user_id),
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ===== Attendance system (attandance-sys/attendance-ms/) =====
CREATE TABLE IF NOT EXISTS teachers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    department VARCHAR(100),
    designation VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS departments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS subjects (
    id INT AUTO_INCREMENT PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    dept_id INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    dept_id INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS attendance_records (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    status VARCHAR(20) NOT NULL,
    comment TEXT,
    date DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (subject_id) REFERENCES subjects(id) ON DELETE CASCADE
);

-- ===== Seed data (placeholder passwords) =====
INSERT IGNORE INTO users (id, username, password, bio) VALUES
    (1, 'alice', 'change-me', 'Hello, I am Alice.'),
    (2, 'bob', 'change-me', 'Hello, I am Bob.');

INSERT IGNORE INTO posts (id, user_id, username, content) VALUES
    (1, 1, 'alice', 'Hello, this is a sample post for the lab.');

INSERT IGNORE INTO comments (id, post_id, username, comment) VALUES
    (1, 1, 'bob', 'Sample comment for testing.');

INSERT IGNORE INTO teachers (id, name, username, password, department, designation) VALUES
    (1, 'Test Teacher', 'teacher1', 'change-me', 'CSE', 'Lecturer');

INSERT IGNORE INTO departments (id, dept_name) VALUES (1, 'CSE');
INSERT IGNORE INTO subjects (id, subject_name, dept_id) VALUES (1, 'Cyber Security', 1);
INSERT IGNORE INTO students (id, student_name, dept_id) VALUES
    (1, 'Student One', 1),
    (2, 'Student Two', 1);
