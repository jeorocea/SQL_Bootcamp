SELECT pizzeria.name, COUNT(*) AS total_count
FROM pizzeria
LEFT JOIN (
SELECT pizzeria_id FROM person_visits
UNION ALL
SELECT menu.pizzeria_id FROM person_order
JOIN menu ON menu.id = person_order.menu_id
) AS combined_visits_orders ON combined_visits_orders.pizzeria_id = pizzeria.id
GROUP BY pizzeria.name
ORDER BY total_count DESC, name 