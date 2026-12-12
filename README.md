# SQL projects

I wrote the original queries in 2022. Looking back at my video game analysis, I’d like to take back what I said about 1990.

## [When were video games at their best?](games.sql)

I wanted at least five reviewed games per year. In my last query I grouped by year **and game** before I counted. Five different games released in the same year could give me five groups of one. I’d end up throwing all five out.

The revised query counts titles with a score for each audience. A game can have a critic score and no user score, so a year can qualify for one list and miss the other. I also rank before rounding.

## [New York City SAT scores](schools.sql)

I looked at the schools with the highest average total scores across the city and then at math scores in Brooklyn. I’ve included the percentage of students tested alongside each result. I’d want to know how many students took the test before comparing two schools.

## Running the queries

Both files use PostgreSQL. These are the columns I used.

- `game_sales(game, year)` and `reviews(game, critic_score, user_score)`. I assume the same game identifier in both tables and one observation per title and year after removing duplicates.
- `schools(school_name, borough, average_reading, average_writing, average_math, percent_tested)`. I assume one row per school.

The original tables aren’t in this repository. I checked the revised queries on small examples with missing scores and duplicate rows. The [screenshots](Extras) go with the original [games](TheGoldenAgeofGaming) and [schools](AnalysisofNY_Education/NY_Education) queries. I haven’t rerun the rankings on the full datasets.
