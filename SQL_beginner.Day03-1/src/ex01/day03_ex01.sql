SELECT id AS id_menu
FROM menu
EXCEPT
SELECT menu_id
FROM person_order
ORDER BY id_menu