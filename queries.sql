USE task_practice;

-- 1. Show all users.
SELECT * FROM users;

-- 2. Show incomplete tasks.
SELECT *
FROM tasks
WHERE completed = FALSE;

-- 3. Show each task with its owner's name.
SELECT
    tasks.id,
    tasks.title,
    users.name AS owner
FROM tasks
JOIN users ON tasks.user_id = users.id;

-- 4. Count tasks for each user.
SELECT
    users.name,
    COUNT(tasks.id) AS task_count
FROM users
LEFT JOIN tasks ON users.id = tasks.user_id
GROUP BY users.id, users.name;

-- 5. Find users with at least two tasks.
SELECT
    users.name,
    COUNT(tasks.id) AS task_count
FROM users
JOIN tasks ON users.id = tasks.user_id
GROUP BY users.id, users.name
HAVING COUNT(tasks.id) >= 2;
