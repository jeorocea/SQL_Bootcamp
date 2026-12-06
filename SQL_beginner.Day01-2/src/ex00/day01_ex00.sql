SELECT id AS object_id, name AS name_id 
FROM person 
UNION
SELECT id, pizza_name 
FROM menu 
ORDER BY object_id, name_id