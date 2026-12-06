SELECT person_order.order_date, 
	CONCAT(person.name, ' (age:', person.age, ')') AS person_information 
FROM person_order
NATURAL JOIN (select person.id as person_id, name, age from person) AS person
ORDER BY order_date, person_information 