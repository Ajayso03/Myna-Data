-- Myna Mahila Foundation | Data Analyst Intern | Task C
-- SQL dialect: PostgreSQL
-- Input tables: users_clean, events_clean, chatbot_clean
-- Load the three cleaned sheets into PostgreSQL using these table names.
-- The data_quality_flag columns are retained for traceability.
--
-- Important assumptions:
-- 1. "Registered users" means distinct user_id values in users_clean.
-- 2. "Chatbot users" means distinct users with at least one row in chatbot_clean.
-- 3. Monthly active users (MAU) means distinct users with >=1 event in a calendar month.
-- 4. User-level totals count event and chatbot rows independently. The child tables are
--    aggregated separately before joining to avoid a many-to-many fan-out.
-- 5. For retention, a user is signup-month active if they have >=1 event between
--    the first day of signup month and the first day of the next month.
--    They are classified as not retained if no event exists in the following month.
--    This is a one-month event-based retention definition, not a measure of app opens only.

-- Q1. Total unique registered users, overall and by state.
SELECT
    COUNT(DISTINCT user_id) AS total_unique_registered_users
FROM users_clean;

SELECT
    COALESCE(NULLIF(BTRIM(state), ''), 'Unknown') AS state,
    COUNT(DISTINCT user_id) AS registered_users
FROM users_clean
GROUP BY COALESCE(NULLIF(BTRIM(state), ''), 'Unknown')
ORDER BY registered_users DESC, state;

-- Q2. Total events by event_name and platform.
-- Note: flagged unknown_event is included transparently as its own category.
SELECT
    COALESCE(NULLIF(BTRIM(event_name), ''), 'Unknown') AS event_name,
    COALESCE(NULLIF(BTRIM(platform), ''), 'Unknown') AS platform,
    COUNT(*) AS total_events
FROM events_clean
GROUP BY
    COALESCE(NULLIF(BTRIM(event_name), ''), 'Unknown'),
    COALESCE(NULLIF(BTRIM(platform), ''), 'Unknown')
ORDER BY total_events DESC, event_name, platform;

-- Q3. Number of users who started a chatbot interaction and their percentage
-- of registered users. A user is counted once even if they have many interactions.
WITH registered AS (
    SELECT COUNT(DISTINCT user_id) AS registered_users
    FROM users_clean
),
chatbot_users AS (
    SELECT COUNT(DISTINCT user_id) AS users_with_chatbot_interaction
    FROM chatbot_clean
    WHERE user_id IS NOT NULL
)
SELECT
    c.users_with_chatbot_interaction,
    r.registered_users,
    ROUND(
        100.0 * c.users_with_chatbot_interaction
        / NULLIF(r.registered_users, 0),
        2
    ) AS percentage_of_registered_users
FROM chatbot_users c
CROSS JOIN registered r;

-- Q4. Monthly active users (unique users with at least one event in each month).
SELECT
    DATE_TRUNC('month', event_timestamp)::date AS activity_month,
    COUNT(DISTINCT user_id) AS monthly_active_users
FROM events_clean
WHERE event_timestamp IS NOT NULL
  AND user_id IS NOT NULL
GROUP BY DATE_TRUNC('month', event_timestamp)::date
ORDER BY activity_month;

-- Q5. User-level summary: signup date, total events, total chatbot interactions,
-- and most recent activity date. Aggregate each child table first to avoid fan-out.
WITH event_summary AS (
    SELECT
        user_id,
        COUNT(*) AS total_events,
        MAX(event_timestamp) AS most_recent_event
    FROM events_clean
    WHERE user_id IS NOT NULL
    GROUP BY user_id
),
chat_summary AS (
    SELECT
        user_id,
        COUNT(*) AS total_chatbot_interactions,
        MAX(interaction_timestamp) AS most_recent_chatbot_interaction
    FROM chatbot_clean
    WHERE user_id IS NOT NULL
    GROUP BY user_id
)
SELECT
    u.user_id,
    u.signup_date,
    COALESCE(e.total_events, 0) AS total_events,
    COALESCE(c.total_chatbot_interactions, 0) AS total_chatbot_interactions,
    GREATEST(e.most_recent_event, c.most_recent_chatbot_interaction) AS most_recent_activity_date
FROM users_clean u
LEFT JOIN event_summary e ON u.user_id = e.user_id
LEFT JOIN chat_summary c ON u.user_id = c.user_id
ORDER BY u.user_id;

-- Q6. Rank states by number of registered users using a window function.
-- DENSE_RANK gives equal ranks to states with equal user counts.
WITH state_counts AS (
    SELECT
        COALESCE(NULLIF(BTRIM(state), ''), 'Unknown') AS state,
        COUNT(DISTINCT user_id) AS registered_users
    FROM users_clean
    GROUP BY COALESCE(NULLIF(BTRIM(state), ''), 'Unknown')
)
SELECT
    state,
    registered_users,
    DENSE_RANK() OVER (ORDER BY registered_users DESC) AS state_rank
FROM state_counts
ORDER BY state_rank, state;

-- Q7. Users active in their signup month but with no event in the following
-- calendar month. This returns the users who meet the "not retained" condition.
-- Users with missing signup_date are excluded because their signup month is unknown.
WITH signup_month_activity AS (
    SELECT DISTINCT
        u.user_id,
        u.signup_date,
        DATE_TRUNC('month', u.signup_date)::date AS signup_month
    FROM users_clean u
    INNER JOIN events_clean e
        ON e.user_id = u.user_id
    WHERE u.signup_date IS NOT NULL
      AND e.event_timestamp >= DATE_TRUNC('month', u.signup_date)
      AND e.event_timestamp < DATE_TRUNC('month', u.signup_date) + INTERVAL '1 month'
)
SELECT
    s.user_id,
    s.signup_date,
    s.signup_month
FROM signup_month_activity s
WHERE NOT EXISTS (
    SELECT 1
    FROM events_clean e_next
    WHERE e_next.user_id = s.user_id
      AND e_next.event_timestamp >= s.signup_month + INTERVAL '1 month'
      AND e_next.event_timestamp < s.signup_month + INTERVAL '2 months'
)
ORDER BY s.signup_month, s.user_id;

-- Retention interpretation / limitation:
-- This query identifies signup-month-active users without a recorded event in the
-- next calendar month. It does not prove permanent churn. Users whose following
-- calendar month is not fully covered by the dataset are right-censored and should
-- be excluded from a final retention-rate denominator or reported separately.
-- Also, the events table contains a flagged unmatched user_id (U9999); such a row
-- cannot join to a registered user and is not counted in user-level retention.
