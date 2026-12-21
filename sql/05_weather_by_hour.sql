-- Weather for each hour: "Bad" if the description contains "rain" or "storm", "Good" otherwise.
-- Written for and run on the course's database of Chicago taxi rides
-- (tables cabs, trips, neighborhoods, weather_records). The database is not part of this repository.

SELECT ts,
CASE WHEN description LIKE '%rain%' OR description LIKE '%storm%' THEN 'Bad'
ELSE 'Good' END AS weather_conditions
FROM weather_records;
