(SELECT p.name AS pizzeria_name
FROM person
JOIN person_order po ON po.person_id = person.id
JOIN menu ON menu.id = po.menu_id
JOIN pizzeria p ON p.id = menu.pizzeria_id
WHERE person.gender = 'female'
EXCEPT 
SELECT p.name AS pizzeria_name
FROM person
JOIN person_order po ON po.person_id = person.id
JOIN menu ON menu.id = po.menu_id
JOIN pizzeria p ON p.id = menu.pizzeria_id
WHERE person.gender = 'male')
UNION
(SELECT p.name AS pizzeria_name
FROM person
JOIN person_order po ON po.person_id = person.id
JOIN menu ON menu.id = po.menu_id
JOIN pizzeria p ON p.id = menu.pizzeria_id
WHERE person.gender = 'male'
EXCEPT 
SELECT p.name AS pizzeria_name
FROM person
JOIN person_order po ON po.person_id = person.id
JOIN menu ON menu.id = po.menu_id
JOIN pizzeria p ON p.id = menu.pizzeria_id
WHERE person.gender = 'female')


