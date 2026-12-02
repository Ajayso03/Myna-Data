# Myna Mahila Foundation -- Data Analyst Intern Assignment

**Case study:** Myna Bolo digital platform\
**Database dialect:** PostgreSQL\
**Analysis tools:** Microsoft Excel, PostgreSQL, SQL\
**AI assistance:** ChatGPT (disclosed below)

## 1. Project overview

This repository contains the analysis deliverables for the Myna Mahila
Foundation Data Analyst Intern technical assignment. The work uses the
supplied synthetic dataset, which contains three operational tables:

-   `users` -- registered user information.
-   `events` -- activities recorded on the digital platform.
-   `chatbot_interactions` -- chatbot interaction records.
-   `data_dictionary` -- supporting descriptions of selected identifiers
    and relationships.

The analysis covers data understanding, data-quality checks, SQL
analysis, dashboard reporting, insights and learning reflection.

## 2. Deliverables

  -------------------------------------------------------------------------------------
  File                                              Description
  ------------------------------------------------- -----------------------------------
  `Myna_Task_A_Data_Understanding.docx`             Table descriptions, candidate keys,
                                                    relationships, duplicate prevention
                                                    and pre-join checks.

  `Myna_Task_B_Cleaned_Data_and_Log.xlsx`           Cleaned tables, quality flags,
                                                    cleaning log, quality summary,
                                                    notes and preserved original
                                                    sheets.

  `Myna_Task_C_PostgreSQL_Queries.sql`              Seven commented PostgreSQL queries
                                                    for the SQL assessment.

  `Myna_Task_C_Query_Results.xlsx`                  Result tables corresponding to the
                                                    SQL questions, calculated from the
                                                    cleaned workbook.

  `Myna_Task_D_Analytics_Dashboard.xlsx`            Excel dashboard, KPI definitions,
                                                    charts, cleaned data and supporting
                                                    summary tables.

  `Myna_Task_E_Insights_and_Recommendations.docx`   Three findings, two recommendations
                                                    and a dataset limitation with
                                                    additional data requests.

  `Myna_Task_F_Learning_Agility.docx`               Learning reflection and AI-tool
                                                    disclosure.
  -------------------------------------------------------------------------------------

## 3. Tools used

-   **Microsoft Excel:** Reviewing the source workbook, documenting data
    cleaning, preparing summary tables and creating the dashboard.
-   **PostgreSQL:** Target SQL dialect for the seven assessment queries.
-   **ChatGPT:** Assistance with structuring the analysis, drafting and
    reviewing SQL, documenting data-quality decisions, and preparing
    written deliverables.

## 4. Data cleaning approach

The cleaned workbook preserves the original source sheets and includes
separate cleaned sheets and a cleaning log.

Key decisions:

-   Exact duplicate rows were removed, retaining the first copy.
-   Missing state, acquisition channel, event timestamp and chatbot
    topic values were retained and flagged rather than guessed.
-   The event with unmatched `user_id` (`U9999`) was retained and
    flagged for investigation.
-   The unrecognised `unknown_event` category was retained and flagged.
-   The negative `message_count` value was set to blank/NA and flagged
    because a message count cannot be negative.
-   The `data_quality_flag` column records issues that remain in the
    cleaned tables.

The cleaned operational tables contain 120 user rows, 1,380 event rows
and 450 chatbot interaction rows after exact duplicate removal.

## 5. Database setup and running the SQL

The SQL script uses **PostgreSQL syntax**. Create a database, for
example:

``` sql
CREATE DATABASE myna_analytics;
```

Import the three cleaned sheets from
`Myna_Task_B_Cleaned_Data_and_Log.xlsx` into PostgreSQL using these
exact table names:

-   `users_clean`
-   `events_clean`
-   `chatbot_clean`

Ensure the imported column names and types match the source columns. In
particular, import `signup_date` as a date, `event_timestamp` and
`interaction_timestamp` as timestamps, and `message_count` as a
numeric/integer field that allows NULL.

Then open `Myna_Task_C_PostgreSQL_Queries.sql` in pgAdmin's Query Tool
(or another PostgreSQL client) and execute the queries. The script
contains:

1.  Unique registered users overall and by state.
2.  Events by event name and platform.
3.  Users with chatbot interactions and their share of registered users.
4.  Monthly active users.
5.  User-level activity summary.
6.  State ranking using `DENSE_RANK()`.
7.  Signup-month activity followed by no event in the next calendar
    month.

**Important:** `Myna_Task_C_Query_Results.xlsx` contains calculated
reference outputs based on the cleaned workbook. It is provided for
review and comparison; it is not evidence that the SQL script was
executed on a live PostgreSQL server. Run the SQL against the imported
tables to verify the results.

## 6. Metric definitions and assumptions

-   **Registered users:** Distinct `user_id` values in `users_clean`.
-   **Chatbot users:** Distinct users with at least one row in
    `chatbot_clean`.
-   **Monthly active users (MAU):** Distinct users with at least one
    event in a calendar month.
-   **Chatbot response mix:** Counts of interaction rows by
    `response_status`; percentages use all cleaned chatbot interaction
    rows as the denominator.
-   **One-month event-based retention:** A user is active in the signup
    month if they have at least one event in that calendar month. They
    are retained if they also have at least one event in the following
    calendar month.
-   **Retention observation window:** Only include signup cohorts whose
    following calendar month is fully covered by the event data when
    calculating a retention rate. Later cohorts are right-censored and
    should not be treated as non-retained.
-   **Unknown and missing categories:** Missing state/channel/topic
    values are shown as `Unknown` in relevant summaries. The flagged
    `unknown_event` remains a separate event category.
-   **Unmatched user IDs:** The `U9999` event is retained for audit but
    cannot be attributed to a registered user in user-level analysis.

## 7. Dashboard

Open `Myna_Task_D_Analytics_Dashboard.xlsx` and select the `Dashboard`
worksheet. It contains KPI cards and charts for:

-   User registrations over time.
-   Registered users by state.
-   Events by activity type.
-   Chatbot interactions by topic.
-   Chatbot response status.
-   Monthly active users.

Supporting cleaned data and summary worksheets are included in the
workbook. The dashboard was prepared in Excel, which is one of the tools
permitted by the assignment.

## 8. Reproducibility checklist

1.  Keep the original assignment dataset unchanged.
2.  Use the cleaned workbook's `users_clean`, `events_clean` and
    `chatbot_clean` sheets as the SQL import source.
3.  Import the sheets into PostgreSQL with the table names specified
    above.
4.  Run the SQL script and compare the output with the query-results
    workbook.
5.  Open the dashboard workbook and verify the charts and metric
    definitions.
6.  Review the cleaning log and assumptions before interpreting the
    results.

## 9. Limitations

The supplied data is synthetic and covers a limited period. It does not
establish whether chatbot answers resolved users' needs or whether
service referrals resulted in access to services. Some records contain
missing or invalid values, and the event taxonomy includes an
unrecognised value. Findings should therefore be treated as descriptive
of this practice dataset, not as definitive evidence of programme
impact.

Additional data that would strengthen future analysis includes a
documented event-tracking specification, chatbot resolution feedback,
referral follow-through outcomes and a longer period of consistently
collected activity data.

## 10. AI-tool disclosure

ChatGPT was used to assist with analysis planning, SQL drafting and
review, data-cleaning documentation, dashboard insight interpretation
and preparation of written deliverables. Outputs were checked against
the supplied dataset and assignment requirements. The candidate should
review the SQL, assumptions and calculations and be prepared to explain
and reproduce the work independently.



links are accessible.

