(SELECT p.name AS pizza_name
FROM person 
JOIN person_visits pv ON pv.person_id = person.id
JOIN pizzeria p ON p.id = pv.pizzeria_id
WHERE person.gender = 'female'
EXCEPT ALL 
SELECT p.name 
FROM person 
JOIN person_visits pv ON pv.person_id = person.id
JOIN pizzeria p ON p.id = pv.pizzeria_id
WHERE person.gender = 'male')
UNION ALL
(SELECT p.name 
FROM person 
JOIN person_visits pv ON pv.person_id = person.id
JOIN pizzeria p ON p.id = pv.pizzeria_id
WHERE person.gender = 'male'
EXCEPT ALL
SELECT p.name 
FROM person 
JOIN person_visits pv ON pv.person_id = person.id
JOIN pizzeria p ON p.id = pv.pizzeria_id
WHERE person.gender = 'female')
ORDER BY pizza_name

