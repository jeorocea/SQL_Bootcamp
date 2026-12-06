CREATE MATERIALIZED VIEW mv_dmitriy_visits_and_eats AS
SELECT pizzeria.name 
FROM pizzeria
JOIN person_visits pv ON pv.pizzeria_id = pizzeria.id AND pv.visit_date = '2022-01-08' 
JOIN person p ON p.id = pv.person_id AND p.name = 'Dmitriy' 
JOIN menu ON menu.pizzeria_id = pizzeria.id AND menu.price < 800

