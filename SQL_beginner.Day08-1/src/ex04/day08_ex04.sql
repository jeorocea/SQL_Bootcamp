--Сессия 1
--Начинаем сесию
	BEGIN;
--Установка и роверка уровня изоляции
	SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
	SHOW TRANSACTION ISOLATION LEVEL;
--Проверяем значение рейтинга
	SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
--Проверяем значение рейтинга, после изменений и остановки сессии 2 и видим, что изменения в сессии 2 в сесии 1 не видны
	SELECT * FROM pizzeria WHERE name  = 'Pizza Hut';
--Останавливаем сесию
	COMMIT;
--Проверяем значение рейтинга, изменения сесии 2 видны
	SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

--Сессия 2
--Начинаем сесию
	BEGIN;
--Установка и роверка уровня изоляции
	SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
	SHOW TRANSACTION ISOLATION LEVEL;
--Устанавливаем рейтинг пиццерии до значения 3
	UPDATE pizzeria SET rating = 3 WHERE name = 'Pizza Hut';
--Останавливаем сесию
	COMMIT;
--Проверяем значение рейтинга 
	SELECT * FROM pizzeria WHERE name  = 'Pizza Hut';