SELECT DISTINCT po.order_date AS action_date,
	(SELECT name FROM person WHERE id = po.person_id) AS person_name
FROM person_order po, person_visits pv
WHERE po.order_date = pv.visit_date
AND po.person_id = pv.person_id
ORDER BY action_date ASC, person_name DESC