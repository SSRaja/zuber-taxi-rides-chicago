-- Flash Cab, Taxi Affiliation Services and all other companies together as "Other",
-- November 1-7, 2017.
-- Written for and run on the course's database of Chicago taxi rides
-- (tables cabs, trips, neighborhoods, weather_records). The database is not part of this repository.

SELECT CASE WHEN cabs.company_name = 'Flash Cab' THEN 'Flash Cab'
WHEN cabs.company_name = 'Taxi Affiliation Services' THEN 'Taxi Affiliation Services'
ELSE 'Other' END AS company,
COUNT(trips.trip_id) AS trips_amount
FROM cabs
INNER JOIN trips ON trips.cab_id = cabs.cab_id
WHERE CAST(trips.start_ts AS date) BETWEEN '2017-11-01' AND '2017-11-07'
GROUP BY company
ORDER BY trips_amount DESC;
