SELECT person.address, pizzeria.name, COUNT(person_order.order_date) AS count_of_orders
FROM person_order
JOIN person ON person.id = person_order.person_id
JOIN menu ON menu.id = person_order.menu_id
JOIN pizzeria on pizzeria.id = menu.pizzeria_id
GROUP BY person.address, pizzeria.name
ORDER BY person.address, pizzeria.name