SET client_encoding = 'UTF8';

-- 10 пользователей со случайными паролями (bcrypt-хэши через pgcrypto)
DO $$
DECLARE
    pwd     TEXT;
    letters CONSTANT TEXT := 'QWERTYUIOPASDFGHJKLZXCVBNM';
    symbols CONSTANT TEXT := '%^!*@_';
    digits  CONSTANT TEXT := '1234567890';
    i       INT;
    k       INT;
BEGIN
    FOR i IN 1..10 LOOP
        pwd := '';

        FOR k IN 1..3 LOOP
            pwd := pwd || substr(letters, 1 + floor(random() * length(letters))::int, 1);
        END LOOP;
        FOR k IN 1..3 LOOP
            pwd := pwd || substr(digits, 1 + floor(random() * length(digits))::int, 1);
        END LOOP;
        FOR k IN 1..2 LOOP
            pwd := pwd || substr(symbols, 1 + floor(random() * length(symbols))::int, 1);
        END LOOP;

        INSERT INTO users(name, password, email)
        VALUES ('user_' || i, crypt(pwd, gen_salt('bf')), 'test' || i || 'email@gmail.com');

        RAISE NOTICE 'user% -> pwd=%', i, pwd;
    END LOOP;

    -- 11-й пользователь без задач: нужен для LEFT JOIN и NOT IN
    INSERT INTO users(name, password, email)
    VALUES ('user_11', crypt('qwerty123', gen_salt('bf')), 'test11email@gmail.com');
END $$;

-- user_id = 1..10 (в свежей базе SERIAL выдаёт именно эти id), одна задача без владельца
INSERT INTO todos (title, is_done, is_urgent, user_id) VALUES
    ('Купить молоко',           false, false, 1),
    ('Позвонить маме',          true,  false, 2),
    ('Сдать отчёт',             false, true,  3),
    ('Записаться к врачу',      false, true,  4),
    ('Помыть посуду',           true,  false, 5),
    ('Разобрать почту',         false, false, 6),
    ('Оплатить интернет',       false, true,  7),
    ('Погулять с собакой',      true,  false, 8),
    ('Прочитать главу книги',   false, false, 9),
    ('Собрать чемодан',         false, true,  10),
    ('Проверить машину',        false, false, 1),
    ('Заказать продукты',       false, true,  2),
    ('Встретиться с друзьями',  true,  false, 3),
    ('Написать план на неделю', false, false, NULL);
