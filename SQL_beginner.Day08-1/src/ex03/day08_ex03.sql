--Сессия 1
--Начинаем сесию
	BEGIN;
--Проверка уровня изоляции
	SHOW TRANSACTION ISOLATION LEVEL;
--Проверяем значение рейтинга
	SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
--Проверяем значение рейтинга, после изменений и остановки сессии 2 
	SELECT * FROM pizzeria WHERE name  = 'Pizza Hut';
--Останавливаем сесию
	COMMIT;
--Проверяем значение рейтинга
	SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

--Сессия 2
--Начинаем сесию
	BEGIN;
--Проверка уровня изоляции
	SHOW TRANSACTION ISOLATION LEVEL;
--Устанавливаем рейтинг пиццерии до значения 3.6
	UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';
--Останавливаем сесию
	COMMIT;
--Проверяем значение рейтинга 
	SELECT * FROM pizzeria WHERE name  = 'Pizza Hut';