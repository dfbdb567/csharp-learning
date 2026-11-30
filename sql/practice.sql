SET client_encoding = 'UTF8';

-- 1. Все задачи, отсортированные по названию
SELECT * FROM todos ORDER BY title;

-- 2. Все невыполненные задачи
SELECT * FROM todos WHERE is_done = false;

-- 3. Срочные и невыполненные одновременно
SELECT * FROM todos WHERE is_urgent AND NOT is_done;

-- 4. Название задачи + имя её пользователя
SELECT u.name, t.title
FROM todos t
JOIN users u ON u.id = t.user_id;

-- 5. Задачи без владельца
SELECT * FROM todos WHERE user_id IS NULL;

-- 6. Все пользователи + их задачи, включая пользователей без задач
SELECT u.name, t.title
FROM users u
LEFT JOIN todos t ON t.user_id = u.id
ORDER BY u.name;

-- 7. Всего задач и сколько выполнено (в одном запросе)
SELECT count(*)                        AS total,
       count(*) FILTER (WHERE is_done) AS done
FROM todos;

-- 8. Количество задач у каждого пользователя
SELECT u.name, count(t.id) AS tasks
FROM users u
LEFT JOIN todos t ON t.user_id = u.id
GROUP BY u.name
ORDER BY tasks DESC, u.name;

-- 9. Пользователи, у которых больше одной задачи (HAVING)
SELECT u.name, count(t.id) AS tasks
FROM users u
JOIN todos t ON t.user_id = u.id
GROUP BY u.name
HAVING count(t.id) > 1;

-- 10. Количество выполненных задач по каждому пользователю
SELECT u.name,
       count(*) FILTER (WHERE t.is_done) AS done
FROM users u
JOIN todos t ON t.user_id = u.id
GROUP BY u.name
ORDER BY done DESC, u.name;

-- 11. Доля выполненных задач в процентах, округлённая
SELECT round(100.0 * count(*) FILTER (WHERE is_done) / count(*)) AS done_percent
FROM todos;

-- 12. Задачи пользователей, у которых email начинается с test1
SELECT u.email, t.title
FROM todos t
JOIN users u ON u.id = t.user_id
WHERE u.email LIKE 'test1%';

-- 13. Пользователь с максимальным числом задач
--     (при равенстве вернётся один из них)
SELECT u.name, count(t.id) AS tasks
FROM users u
JOIN todos t ON t.user_id = u.id
GROUP BY u.name
ORDER BY tasks DESC
LIMIT 1;

-- 14. Пользователи без задач — два способа
-- (а) LEFT JOIN + IS NULL
SELECT u.name
FROM users u
LEFT JOIN todos t ON t.user_id = u.id
WHERE t.id IS NULL;

-- (б) NOT IN. Важно: подзапрос отфильтрован IS NOT NULL.
--     Если оставить NOT IN (SELECT user_id FROM todos) — вернётся ПУСТО,
--     потому что сравнивать с NULL нельзя, и всё выражение даёт NULL.
SELECT name
FROM users
WHERE id NOT IN (SELECT user_id FROM todos WHERE user_id IS NOT NULL);
