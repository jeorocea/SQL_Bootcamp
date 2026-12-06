--Сессия 1
--Начинаем сесию
	BEGIN;
--Установка и роверка уровня изоляции
	SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
	SHOW TRANSACTION ISOLATION LEVEL;
--Суммирование рейтингов 
	SELECT SUM(rating) FROM pizzeria;
--Суммирование рейтингов после изменений во второй сессии и видим, что рейтинг не изменился 
	SELECT SUM(rating) FROM pizzeria;
--Завершение сессии
	COMMIT;
--Суммирование рейтингов. изменения вступили с силу
	SELECT SUM(rating) FROM pizzeria;
	
--Сессия 2
--Начинаем сесию
	BEGIN;
--Проверка уровня изоляции
	SHOW TRANSACTION ISOLATION LEVEL;
--Устанавливаем рейтинг пиццерии до значения 5
	UPDATE pizzeria SET rating = 5 WHERE name = 'Pizza Hut';
--Завершение сессии
	COMMIT;
--Суммирование рейтингов 
	SELECT SUM(rating) FROM pizzeria;
	