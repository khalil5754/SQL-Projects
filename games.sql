-- Which years had the best reviews? Compare user and critic scores separately.
-- In these tables game is the title/platform key. Count it once per year.
WITH titles AS (
    SELECT DISTINCT game, year
    FROM game_sales
    WHERE year IS NOT NULL
),
scores AS (
    SELECT game,
           AVG(critic_score::numeric) AS critic,
           AVG(user_score::numeric) AS player
    FROM reviews
    GROUP BY game
),
yearly AS (
    SELECT t.year, v.audience, COUNT(v.score) AS reviewed,
           AVG(v.score) AS mean_score
    FROM titles AS t
    JOIN scores AS s USING (game)
    CROSS JOIN LATERAL (VALUES ('critics', s.critic), ('players', s.player))
        AS v(audience, score)
    GROUP BY t.year, v.audience
    HAVING COUNT(v.score) >= 5
),
ranked AS (
    SELECT *, ROW_NUMBER() OVER (
        PARTITION BY audience ORDER BY mean_score DESC, reviewed DESC, year
    ) AS position
    FROM yearly
)
SELECT audience, position, year, reviewed, ROUND(mean_score, 2) AS avg_score
FROM ranked
WHERE position <= 10
ORDER BY audience, position;

