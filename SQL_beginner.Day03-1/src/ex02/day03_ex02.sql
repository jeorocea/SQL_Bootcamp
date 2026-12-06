SELECT menu.pizza_name, menu.price, pizzeria.name AS pizzeria_name
FROM (
	SELECT id AS menu_id
	FROM menu
	EXCEPT
	SELECT menu_id
	FROM person_order ) AS tablica1
JOIN menu ON tablica1.menu_id = menu.id
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
ORDER BY pizza_name, price