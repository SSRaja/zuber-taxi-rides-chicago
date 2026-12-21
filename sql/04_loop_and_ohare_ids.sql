-- The ids of the Loop and O'Hare neighborhoods (result: Loop 50, O'Hare 63).
-- Written for and run on the course's database of Chicago taxi rides
-- (tables cabs, trips, neighborhoods, weather_records). The database is not part of this repository.

SELECT neighborhood_id, name
FROM neighborhoods
WHERE name LIKE '%Hare' OR name LIKE 'Loop';
