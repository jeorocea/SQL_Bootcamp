SELECT person.address, 
ROUND(CAST(MAX(age) - CAST(MIN(age) AS NUMERIC) / CAST(MAX(age) AS NUMERIC) AS NUMERIC), 2) AS formula, 
ROUND(AVG(age), 2) AS average, 
CASE 
	WHEN ROUND(CAST(MAX(age) - CAST(MIN(age) AS NUMERIC) / CAST(MAX(age) AS NUMERIC) AS NUMERIC), 2) > ROUND(AVG(age), 2) 
	THEN 'true'
    ELSE 'false'
	END AS comparison
FROM person
GROUP BY person.address
ORDER BY person.address