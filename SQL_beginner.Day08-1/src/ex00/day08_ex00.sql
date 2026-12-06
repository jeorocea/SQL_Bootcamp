-- Сессия 1
--Начинаем новую транзакцию
BEGIN; 
-- Проверяем рейтинг пиццерии до изменений
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Вносим изменение в таблицу
UPDATE pizzeria SET rating = 5 WHERE name = 'Pizza Hut';
--Снова проверяем изменения 
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
--Завершаем транзакцию, делая все изменения внутри транзакции постоянными
COMMIT;

--Сессия 2
--Используем запрос до завершения транзакции и после. Должны быть разные результаты
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';



