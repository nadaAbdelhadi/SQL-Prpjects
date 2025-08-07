SELECT i.airline
	,I.class
	,COUNT(i.flight) total_flights
	,AVERAGE
FROM [dbo].[airlines_flights_data] i
LEFT JOIN (
	SELECT class
		,AVG(price) AVERAGE
	FROM [dbo].[airlines_flights_data]
	GROUP BY class
	) AV ON AV.class = I.class
GROUP BY I.class
	,i.airline
	,AVERAGE
ORDER BY airline ASC