SELECT DISTINCT person.name AS person_name, menu.pizza_name AS pizze_name, pizzeria.name AS pizzeria_name
FROM person_visits
JOIN person on person.id = person_visits.person_id
JOIN person_order on person_order.person_id = person_visits.person_id
JOIN menu on menu.id = person_order.menu_id
JOIN pizzeria on pizzeria.id = menu.pizzeria_id
ORDER BY person_name, pizze_name, pizzeria_name;