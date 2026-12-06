WITH RECURSIVE tours (point1, point2, result_cost, level, path) AS (
	--
    SELECT point1, point2, 0, 0, cast('{a,' AS text)
    FROM nodes
    WHERE point1 = 'a'
    UNION ALL
	--
    SELECT n.point1, n.point2, t.result_cost + n.cost AS result_cost, level + 1, t.path || n.point1 || ','
    FROM nodes n
    JOIN tours t ON t.point1 = n.point2
    WHERE n.point1 != 'a' AND path NOT LIKE ('%' || n.point1 || '%')
),
final_tours AS ( SELECT 
        			(MIN(tours.result_cost) + (
            			SELECT cost
            			FROM nodes
            			WHERE point1 = (SELECT SUBSTRING(tours.path, LENGTH(tours.path) - 1, 1)) AND point2 = 'a'
        			)) AS total_cost, (path || 'a}') AS tour
    			FROM tours
    			WHERE level = 3
    			GROUP BY path
    			ORDER BY 1, 2
)
SELECT *
FROM final_tours
--WHERE total_cost = (SELECT MIN(total_cost) FROM final_tours)
ORDER BY 1, 2;
