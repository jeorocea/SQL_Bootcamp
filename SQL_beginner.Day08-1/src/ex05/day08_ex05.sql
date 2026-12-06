--Сессия 1
--Начинаем сесию
	BEGIN;
--Проверка уровня изоляции
	SHOW TRANSACTION ISOLATION LEVEL;
--Суммирование рейтингов 
	SELECT SUM(rating) FROM pizzeria;
--Суммирование рейтингов после изменений во второй сессии
	SELECT SUM(rating) FROM pizzeria;
--Завершение сессии
	COMMIT;
--Суммирование рейтингов 
	SELECT SUM(rating) FROM pizzeria;
	
	
--Сессия 2
--Начинаем сесию
	BEGIN;
--Проверка уровня изоляции
	SHOW TRANSACTION ISOLATION LEVEL;
--Устанавливаем рейтинг пиццерии до значения 1
	UPDATE pizzeria SET rating = 1 WHERE name = 'Pizza Hut';
--Завершение сессии
	COMMIT;
--Суммирование рейтингов 
	SELECT SUM(rating) FROM pizzeria;