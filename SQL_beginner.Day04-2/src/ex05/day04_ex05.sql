CREATE VIEW v_price_with_discount AS
SELECT person.name, menu.pizza_name, menu.price, ROUND(menu.price - menu.price * 0.1) AS discount_price
FROM person
JOIN person_order po ON po.person_id = person.id
JOIN menu ON menu.id = po.menu_id
ORDER BY name, pizza_name