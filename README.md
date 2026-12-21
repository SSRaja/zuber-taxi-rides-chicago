# Zuber: taxi rides in Chicago, November 2017

An analysis of taxi ride data in Chicago for Zuber, a new ride-sharing company. It looks at which taxi companies and neighborhoods get the most rides and tests whether rain changes how long rides from the Loop to O'Hare Airport take on Saturdays.

## The question

Who are Zuber's largest competitors, where do rides end, and does the average duration of rides from the Loop to O'Hare International Airport change on rainy Saturdays?

## Data

The data comes from the TripleTen Data Scientist course and isn't included in this repository. Three files were produced earlier in the course by parsing a weather page and querying a database with SQL; that code is shown in the notebook for reference. The notebook reads the files from `/datasets/`, the path used on the course platform: rides per taxi company on November 15 and 16, 2017, average drop-offs per neighborhood in November 2017, and Saturday rides from the Loop to O'Hare with the weather at the start of each ride.

## Approach

- Checked data types, missing values, duplicates and distributions.
- Ranked companies by rides and neighborhoods by drop-offs, with shares of the total, and grouped small companies into "Other" so the charts cover everything.
- Removed rides shorter than 15 minutes (10 of 1,068) as most likely recording errors for a route of about 17 miles, and kept the repeated rows, which can't be confirmed as duplicates without ride ids.
- Tested the hypothesis with Levene's test and the t-test for two independent samples (alpha 0.05), then checked the result by date and by start hour.

## Key results

- **Companies:** the market was concentrated. Flash Cab made 14.2% of the 137,311 rides on November 15 and 16, and the top 10 of 64 companies made 72.3%.
- **Neighborhoods:** drop-offs cluster downtown. The Loop, River North, Streeterville and West Loop take 56.9% of all drop-offs, O'Hare is fifth, and the top 10 neighborhoods take 76.7%.
- **Weather:** Saturday rides from the Loop to O'Hare took 2,449.08 s on average in bad weather against 2,017.31 s in good weather, about 7 minutes (21%) longer, and the ride-level test rejects equal durations (p-value 1.36e-12).
- **But the evidence is weaker than it looks:** the difference shows on November 4 and not on November 18, the dry Saturdays were faster in general, and a test on per-hour averages is not significant (p-value 0.0874). With only two rainy Saturdays, the data can't separate the rain from the date and time of day, so the comparison should be repeated on more Saturdays before Zuber relies on it.

## Charts

The `charts/` folder holds the notebook's three charts: rides per taxi company, the top 10 neighborhoods by drop-offs, and ride durations by weather.

## Tools

Python, pandas, Matplotlib, SciPy, SQL (earlier steps, shown for reference), Jupyter Notebook

## Files

```
README.md
zuber-taxi-rides-chicago.ipynb   the analysis notebook, with its outputs
charts/                          the charts from the notebook as PNG files
```
