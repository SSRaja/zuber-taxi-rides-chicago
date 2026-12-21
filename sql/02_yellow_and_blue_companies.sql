-- Rides per company with "Yellow" or "Blue" in its name, November 1-7, 2017.
-- The two LIKE conditions are in brackets so that the date filter applies to both.
-- Written for and run on the course's database of Chicago taxi rides
-- (tables cabs, trips, neighborhoods, weather_records). The database is not part of this repository.

SELECT cabs.company_name AS company_name, COUNT(trips.trip_id) AS trips_amount
FROM cabs
INNER JOIN trips ON trips.cab_id = cabs.cab_id
WHERE CAST(trips.start_ts AS date) BETWEEN '2017-11-01' AND '2017-11-07'
AND (cabs.company_name LIKE '%Yellow%' OR cabs.company_name LIKE '%Blue%')
GROUP BY company_name;
