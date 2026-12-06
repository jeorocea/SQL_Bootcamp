--Сессия 1
--Проверяем, что база данных находится на стандартном уровне изоляции
	SHOW TRANSACTION ISOLATION LEVEL;
--Проверяем значение рейтинга
	SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
--Устанавливаем рейтинг пиццерии до значения 4
	UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';
--Останавливаем сесию
	COMMIT;
--Проверяем значение рейтинга 
	SELECT * FROM pizzeria WHERE name  = 'Pizza Hut';

--Сессия 2
--Проверяем, что база данных находится на стандартном уровне изоляции
	SHOW TRANSACTION ISOLATION LEVEL;
--Проверяем значение рейтинга
	SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
--Устанавливаем рейтинг пиццерии до значения 3.6
	UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';
--Останавливаем сесию
	COMMIT;
--Проверяем значение рейтинга 
	SELECT * FROM pizzeria WHERE name  = 'Pizza Hut';