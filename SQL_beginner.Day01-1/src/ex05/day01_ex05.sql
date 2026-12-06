SELECT p.id AS person_id,
    p.name AS person_name,
    p.age AS person_age,
    p.gender AS person_gender,
    p.address AS person_address,
    pr.id AS pizzeria_id,
    pr.name AS pizzeria_name,
    pr.rating AS pizzeria_rating
FROM person p
CROSS JOIN pizzeria pr
ORDER BY person_id, pizzeria_id;
