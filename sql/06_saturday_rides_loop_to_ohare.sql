-- Saturday rides from the Loop to O'Hare with the weather in the hour each ride started.
-- The result is the file project_sql_result_07.csv that the notebook reads.
-- trips and weather_records have no direct connection, so they are joined on the hour.
-- EXTRACT(isodow ...) gives 6 for Saturday.
-- Written for and run on the course's database of Chicago taxi rides
-- (tables cabs, trips, neighborhoods, weather_records). The database is not part of this repository.

SELECT trips.start_ts AS start_ts,
CASE WHEN weather_records.description LIKE '%rain%' OR weather_records.description LIKE '%storm%' THEN 'Bad'
ELSE 'Good' END AS weather_conditions,
trips.duration_seconds AS duration_seconds
FROM trips
INNER JOIN weather_records ON weather_records.ts = trips.start_ts
WHERE trips.pickup_location_id = 50
AND trips.dropoff_location_id = 63
AND EXTRACT(isodow FROM trips.start_ts) = 6
ORDER BY trips.trip_id;
