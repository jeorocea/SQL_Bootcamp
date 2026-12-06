WITH calendar_dates AS (
	SELECT generate_series('2022-01-01'::date, '2022-01-10', '1 day') AS missing_date
)
SELECT DATE(calendar_dates.missing_date) AS missing_date
FROM calendar_dates
LEFT JOIN person_visits ON (calendar_dates.missing_date) = person_visits.visit_date 
AND (person_visits.person_id = 1 OR person_visits.person_id = 2)
WHERE person_visits.visit_date IS NULL
ORDER BY missing_date;