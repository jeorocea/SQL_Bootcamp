SELECT person.name
FROM person
JOIN person_order po ON po.person_id = person.id
JOIN menu ON menu.id = po.menu_id
WHERE menu.pizza_name = 'pepperoni pizza' AND person.gender = 'female'
INTERSECT
SELECT person.name
FROM person
JOIN person_order po ON po.person_id = person.id
JOIN menu ON menu.id = po.menu_id
WHERE menu.pizza_name = 'cheese pizza' AND person.gender = 'female'
ORDER BY name 
