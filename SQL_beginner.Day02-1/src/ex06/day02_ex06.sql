SELECT menu.pizza_name, p.name AS pizzeria_name
FROM person_order po
JOIN menu ON menu.id = po.menu_id
JOIN pizzeria p ON p.id = menu.pizzeria_id
JOIN person ON person.id = po.person_id
WHERE person.name = 'Denis' OR person.name = 'Anna'
ORDER BY pizza_name, pizzeria_name