-- Rides per taxi company on November 15-16, 2017.
-- The result is the file project_sql_result_01.csv that the notebook reads.
-- Written for and run on the course's database of Chicago taxi rides
-- (tables cabs, trips, neighborhoods, weather_records). The database is not part of this repository.

SELECT cabs.company_name AS company_name, COUNT(trips.trip_id) AS trips_amount
FROM cabs
INNER JOIN trips ON trips.cab_id = cabs.cab_id
WHERE CAST(trips.start_ts AS date) BETWEEN '2017-11-15' AND '2017-11-16'
GROUP BY company_name
ORDER BY trips_amount DESC;
