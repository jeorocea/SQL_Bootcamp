SELECT person.name
FROM person 
JOIN person_order po ON po.person_id = person.id
JOIN menu ON menu.id = po.menu_id AND (menu.pizza_name = 'pepperoni pizza' OR menu.pizza_name = 'mushroom pizza')
WHERE person.gender = 'male' AND (person.address = 'Moscow' OR person.address = 'Samara')
ORDER BY name DESC