-- How many schools are missing participation data?
SELECT COUNT(*) AS schools,
       COUNT(*) FILTER (WHERE percent_tested IS NULL) AS missing_participation
FROM schools;

-- Each row represents one school. Rank complete sets of subject averages.
SELECT school_name, borough,
       average_reading + average_writing + average_math AS avg_sat,
       percent_tested
FROM schools
WHERE average_reading IS NOT NULL
  AND average_writing IS NOT NULL
  AND average_math IS NOT NULL
ORDER BY avg_sat DESC, school_name, borough
LIMIT 10;

-- A missing reading or writing score doesn't disqualify a math score.
SELECT school_name, average_math, percent_tested
FROM schools
WHERE borough = 'Brooklyn' AND average_math IS NOT NULL
ORDER BY average_math DESC, school_name
LIMIT 5;

