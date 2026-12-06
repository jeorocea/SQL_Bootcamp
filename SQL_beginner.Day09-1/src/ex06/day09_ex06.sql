CREATE OR REPLACE FUNCTION fnc_person_visits_and_eats_on_date
(IN pperson VARCHAR DEFAULT 'Dmitriy', IN pprice INTEGER DEFAULT 500, IN pdate DATE DEFAULT '2022-01-08')
RETURNS TABLE (name VARCHAR) AS $$ 
BEGIN
RETURN QUERY SELECT pizzeria.name FROM pizzeria 
JOIN person_visits ON person_visits.pizzeria_id = pizzeria.id
JOIN person ON person.id = person_visits.person_id
JOIN person_order ON person_order.person_id = person_visits.person_id
JOIN menu ON menu.id = person_order.menu_id
WHERE person_order.order_date = pdate AND menu.price < pprice AND person.name = pperson;
END;
$$LANGUAGE plpgsql;

