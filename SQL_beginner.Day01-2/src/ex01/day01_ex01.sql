SELECT name AS name_id 
FROM person 
UNION ALL
SELECT pizza_name 
FROM menu 
ORDER BY name_id