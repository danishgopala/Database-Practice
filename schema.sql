CREATE DATABASE IF NOT EXISTS task_practice;
USE task_practice;

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE tasks (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    completed BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

INSERT INTO users (name, email) VALUES
('Alex Morgan', 'alex@example.com'),
('Jordan Lee', 'jordan@example.com');

INSERT INTO tasks (user_id, title, completed) VALUES
(1, 'Learn SQL joins', TRUE),
(1, 'Build REST API', FALSE),
(2, 'Practice React', FALSE);
