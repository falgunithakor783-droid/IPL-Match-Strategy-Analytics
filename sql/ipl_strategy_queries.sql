-- ==========================================
-- IPL MATCH STRATEGY ANALYTICS
-- Milestone 2: SQL Analytics
-- Database: ipl_strategy
-- ==========================================

USE ipl_strategy;


-- ==========================================
-- QUERY 1: Total Matches Per Season
-- ==========================================

SELECT
    season,
    COUNT(*) AS total_matches
FROM matches
GROUP BY season
ORDER BY season;


-- ==========================================
-- QUERY 2: Team-wise Winning Performance
-- ==========================================

SELECT
    winner,
    COUNT(*) AS total_wins
FROM matches
WHERE winner IS NOT NULL
GROUP BY winner
ORDER BY total_wins DESC;

-- ==========================================
-- QUERY 3: Venue-wise Team Wins using JOIN
-- ==========================================

SELECT
    m.venue,
    m.winner,
    COUNT(DISTINCT m.id) AS total_wins

FROM matches AS m

INNER JOIN deliveries AS d
    ON m.id = d.match_id

WHERE m.winner IS NOT NULL

GROUP BY m.venue, m.winner

ORDER BY m.venue, total_wins DESC;

-- ==========================================
-- QUERY 4: Toss Decision vs Match Result
-- ==========================================

SELECT
    toss_decision,
    COUNT(*) AS total_matches,
    SUM(
        CASE
            WHEN toss_winner = winner THEN 1
            ELSE 0
        END
    ) AS toss_winner_victories
FROM matches
WHERE winner IS NOT NULL
GROUP BY toss_decision
ORDER BY total_matches DESC;

-- ==========================================
-- QUERY 5: Phase-wise Run Analysis
-- ==========================================

SELECT
    CASE
        WHEN `over` BETWEEN 0 AND 5 THEN 'Powerplay'
        WHEN `over` BETWEEN 6 AND 14 THEN 'Middle Overs'
        WHEN `over` BETWEEN 15 AND 19 THEN 'Death Overs'
    END AS match_phase,

    SUM(total_runs) AS total_runs,
    COUNT(*) AS total_deliveries,
    ROUND(AVG(total_runs), 2) AS average_runs_per_delivery

FROM deliveries

GROUP BY match_phase
ORDER BY
    CASE match_phase
        WHEN 'Powerplay' THEN 1
        WHEN 'Middle Overs' THEN 2
        WHEN 'Death Overs' THEN 3
    END;

-- ==========================================
-- QUERY 6: Phase-wise Wicket Analysis
-- ==========================================

SELECT
    CASE
        WHEN `over` BETWEEN 0 AND 5 THEN 'Powerplay'
        WHEN `over` BETWEEN 6 AND 14 THEN 'Middle Overs'
        WHEN `over` BETWEEN 15 AND 19 THEN 'Death Overs'
    END AS match_phase,

    SUM(is_wicket) AS total_wickets,
    COUNT(DISTINCT match_id) AS matches_analyzed

FROM deliveries

GROUP BY match_phase
ORDER BY
    CASE match_phase
        WHEN 'Powerplay' THEN 1
        WHEN 'Middle Overs' THEN 2
        WHEN 'Death Overs' THEN 3
    END;

-- ==========================================
-- QUERY 7: Team-wise Death Overs Performance
-- ==========================================

SELECT
    batting_team,
    SUM(total_runs) AS total_runs,
    COUNT(*) AS total_deliveries,

    ROUND(
        SUM(total_runs) * 6.0 /
        NULLIF(
            SUM(
                CASE
                    WHEN extras_type IS NULL
                      OR LOWER(extras_type) NOT IN ('wides', 'noballs')
                    THEN 1
                    ELSE 0
                END
            ), 0
        ),
        2
    ) AS death_over_run_rate

FROM deliveries

WHERE `over` BETWEEN 15 AND 19

GROUP BY batting_team
ORDER BY death_over_run_rate DESC;


-- ==========================================
-- QUERY 8: Team-wise Powerplay Performance
-- ==========================================

SELECT
    batting_team,
    SUM(total_runs) AS total_runs,
    COUNT(*) AS total_deliveries,

    ROUND(
        SUM(total_runs) * 6.0 /
        NULLIF(
            SUM(
                CASE
                    WHEN extras_type IS NULL
                      OR LOWER(extras_type) NOT IN ('wides', 'noballs')
                    THEN 1
                    ELSE 0
                END
            ), 0
        ),
        2
    ) AS powerplay_run_rate

FROM deliveries

WHERE `over` BETWEEN 0 AND 5

GROUP BY batting_team
ORDER BY powerplay_run_rate DESC;

-- ==========================================
-- QUERY 9: Top 10 Death Overs Bowlers
-- ==========================================

SELECT
    bowler,

    SUM(
        CASE
            WHEN is_wicket = 1
             AND dismissal_kind IS NOT NULL
             AND LOWER(dismissal_kind) NOT IN (
                 'run out',
                 'retired hurt',
                 'retired out',
                 'obstructing the field'
             )
            THEN 1
            ELSE 0
        END
    ) AS total_wickets

FROM deliveries

WHERE `over` BETWEEN 15 AND 19

GROUP BY bowler
ORDER BY total_wickets DESC
LIMIT 10;


-- ==========================================
-- QUERY 10: Team-wise Season Performance
-- ==========================================

SELECT
    season,
    winner AS team,
    COUNT(*) AS total_wins

FROM matches

WHERE winner IS NOT NULL

GROUP BY season, winner

ORDER BY season, total_wins DESC;

-- ==========================================
-- QUERY 11: Year-over-Year Team Wins Comparison
-- ==========================================

WITH team_season_wins AS (
    SELECT
        season,
        winner AS team,
        COUNT(*) AS total_wins
    FROM matches
    WHERE winner IS NOT NULL
    GROUP BY season, winner
),

wins_comparison AS (
    SELECT
        season,
        team,
        total_wins,

        LAG(total_wins) OVER (
            PARTITION BY team
            ORDER BY season
        ) AS previous_season_wins

    FROM team_season_wins
)

SELECT
    season,
    team,
    total_wins,
    previous_season_wins,

    total_wins - previous_season_wins AS wins_difference

FROM wins_comparison
ORDER BY team, season;

-- ==========================================
-- QUERY 12: Toss Winner vs Match Winner
-- ==========================================

SELECT
    COUNT(*) AS total_matches,

    SUM(
        CASE
            WHEN toss_winner = winner THEN 1
            ELSE 0
        END
    ) AS toss_winner_won_match,

    SUM(
        CASE
            WHEN toss_winner <> winner THEN 1
            ELSE 0
        END
    ) AS toss_winner_lost_match,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN toss_winner = winner THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS toss_to_match_win_percentage

FROM matches

WHERE winner IS NOT NULL
  AND toss_winner IS NOT NULL;

-- ==========================================
-- QUERY 13: Team-wise Dot Ball Percentage
-- ==========================================

SELECT
    batting_team,

    COUNT(*) AS total_deliveries,

    SUM(
        CASE
            WHEN total_runs = 0 THEN 1
            ELSE 0
        END
    ) AS dot_balls,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN total_runs = 0 THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS dot_ball_percentage

FROM deliveries

GROUP BY batting_team
ORDER BY dot_ball_percentage ASC;

-- ==========================================
-- QUERY 14: Venue-wise Batting First vs Chasing
-- ==========================================

SELECT
    venue,

    COUNT(*) AS total_matches,

    SUM(
        CASE
            WHEN toss_decision = 'bat'
             AND toss_winner = winner
            THEN 1
            ELSE 0
        END
    ) AS toss_batting_first_wins,

    SUM(
        CASE
            WHEN toss_decision = 'field'
             AND toss_winner = winner
            THEN 1
            ELSE 0
        END
    ) AS toss_fielding_first_wins

FROM matches

WHERE winner IS NOT NULL
  AND toss_winner IS NOT NULL

GROUP BY venue
ORDER BY total_matches DESC;


-- ==========================================
-- QUERY 15: Team-wise Batting Phase Strategy
-- ==========================================

SELECT
    batting_team,

    SUM(
        CASE
            WHEN `over` BETWEEN 0 AND 5
            THEN total_runs ELSE 0
        END
    ) AS powerplay_runs,

    SUM(
        CASE
            WHEN `over` BETWEEN 6 AND 14
            THEN total_runs ELSE 0
        END
    ) AS middle_overs_runs,

    SUM(
        CASE
            WHEN `over` BETWEEN 15 AND 19
            THEN total_runs ELSE 0
        END
    ) AS death_overs_runs,

    SUM(total_runs) AS overall_runs

FROM deliveries

GROUP BY batting_team
ORDER BY overall_runs DESC;