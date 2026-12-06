SELECT p.name AS pizzeria_name
FROM person 
JOIN person_visits pv ON pv.person_id = person.id
JOIN pizzeria p ON p.id = pv.pizzeria_id
WHERE person.name = 'Andrey'
EXCEPT 
SELECT p.name AS pizzeria_name
FROM person 
JOIN person_order po ON po.person_id = person.id
JOIN menu ON menu.id = po.menu_id
JOIN pizzeria p ON p.id = menu.pizzeria_id
WHERE person.name = 'Andrey'
ORDER BY pizzeria_name