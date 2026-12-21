# Zuber: taxi rides in Chicago, November 2017

Does rain make Saturday rides from the Loop to O'Hare Airport longer? The first answer is yes, by about 7 minutes, with a p-value of 1.36e-12. This project is mostly about why that answer is weaker than it looks.

It is the Sprint 6 project (Data Collection and Storage, SQL) of TripleTen's Data Scientist program. The brief, the database and the data come from the course, and Zuber, a ride-sharing company launching in Chicago, is the course's scenario.

**Notebook:** [zuber-taxi-rides-chicago.ipynb](zuber-taxi-rides-chicago.ipynb) · **SQL:** [sql/](sql)

## Results

**The weather question**

- Across 1,058 Saturday rides, those that started in rain or a storm took 40.8 minutes on average against 33.6 in good weather. A t-test on the rides rejects equal means (p = 1.36e-12).
- The rain fell on only two of the four Saturdays. On November 4 the rainy rides were longer than that day's dry rides. On November 18 they were not (p = 0.928).
- Rides that start in the same hour share traffic and weather, so they aren't independent observations. A test on one average per start hour (12 rainy hours against 67 dry ones) is not significant (p = 0.0874).
- In minutes: 7.2 longer per ride (95% interval 5.2 to 9.2), 5.3 longer per start hour (95% interval -0.8 to 11.5, which includes zero).

![Average ride duration by start hour on each of the four Saturdays, with rainy hours marked](charts/04-duration-by-start-hour-and-date.png)

Each line is one Saturday. Time of day matters more than weather, and the two rainy Saturdays (November 4 and 18) were slow all afternoon, in their dry hours as well as their rainy ones. Rainy mornings on November 18 were no slower than dry mornings. So the data shows an association between rain and longer rides, and it can't separate the rain from the date and the time of day. With two rainy Saturdays, the comparison should be repeated on more data before anyone plans around it.

**The market**

- On November 15 and 16, 64 taxi companies made 137,311 rides. Flash Cab made 14.2% of them and the top 10 companies 72.3%.
- Drop-offs cluster downtown: the Loop, River North, Streeterville and West Loop take 56.9% of all drop-offs, and O'Hare is fifth.

![Rides per taxi company on November 15 and 16, 2017](charts/01-rides-per-company.png)

## Approach

- **Earlier course steps, shown for reference:** the weather table was parsed from a web page with `requests` and BeautifulSoup, and the ride data was pulled from the course's database with SQL. The six queries are in [sql/](sql). They were run in the course environment, which isn't available here, so this repository doesn't rerun them.
- **In the notebook:** checks of types, missing values and duplicates; rankings with shares of the total; the hypothesis test (Levene's test, then a t-test for two independent samples, alpha 0.05); and robustness checks by date and by start hour.
- Rides shorter than 15 minutes (10 of 1,068) were removed as likely recording errors for a route of about 17 miles. The test gives the same result with them kept.

## What was added after the course project

Section 5.5 (the chart above and the confidence intervals) was added later. Everything else is the project as submitted. The charts use one common style, set in a cell after the imports. The numbers they show are unchanged.

## Limits

- Four Saturdays, two with rain: the weather comparison is also a comparison between dates.
- "Bad" weather is a text match on "rain" or "storm" in the hourly description.
- Start times are rounded to the hour, and the weather is that of the hour the ride started.
- Company shares cover two days.

## Data

Three files from the TripleTen course, not included in this repository:

- `project_sql_result_01.csv`: `company_name`, `trips_amount` (rides per company on November 15 and 16, 2017)
- `project_sql_result_04.csv`: `dropoff_location_name`, `average_trips` (average drop-offs per neighborhood in November 2017)
- `project_sql_result_07.csv`: `start_ts`, `weather_conditions`, `duration_seconds` (Saturday rides from the Loop to O'Hare)

## Run it

The notebook looks for the data in `/datasets` (the course platform), then in a `data/` folder next to the notebook. Setting the `DATA_DIR` environment variable overrides both.

```
python3.9 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt jupyter
jupyter notebook zuber-taxi-rides-chicago.ipynb
```

`requirements.txt` pins the versions the notebook was last run with, on Python 3.9.

## Tools

Python, pandas, Matplotlib, SciPy, SQL, Jupyter
