# Myna Mahila Foundation — Data Analyst Intern Assignment

**Case Study:** Myna Bolo Digital Platform  
**Database:** PostgreSQL  
**Analysis & Dashboard:** Microsoft Excel  
**Assignment:** Data Analyst Intern Technical Assessment

---

## 1. Project Overview

This repository contains my submission for the Data Analyst Intern technical assignment from **Myna Mahila Foundation**.

The project analyses the supplied synthetic dataset for the Myna Bolo digital platform. It covers data understanding, data cleaning, SQL-based analysis, dashboard development, business insights, and learning agility.

The dataset consists of the following sheets:

| Dataset | Description |
|---|---|
| `users` | Registered user information |
| `events` | Activities recorded on the digital platform |
| `chatbot_interactions` | User interactions with the chatbot |
| `data_dictionary` | Supporting descriptions of identifiers and relationships |

## 2. Assignment Deliverables

The repository contains the following deliverables:

| Task | File | Description |
|---|---|---|
| A – Data Understanding | `Myna_Task_A_Data_Understanding.docx` | Table structure, candidate keys, relationships, duplicate prevention, and pre-join checks |
| B – Data Cleaning | `Myna_Task_B_Cleaned_Data_and_Log.xlsx` | Cleaned datasets, data-quality flags, cleaning log, quality summary, and original sheets |
| C – SQL Analysis | `Myna_Task_C_PostgreSQL_Queries.sql` | Seven commented PostgreSQL queries addressing the assignment questions |
| C – Query Results | `Myna_Task_C_Query_Results.xlsx` | Reference result tables calculated from the cleaned dataset |
| D – Dashboard | `Myna_Task_D_Analytics_Dashboard.xlsx` | Excel dashboard with KPI cards, charts, definitions, and supporting data |
| E – Insights | `Myna_Task_E_Insights_and_Recommendations.docx` | Three findings, two recommendations, and one limitation |
| F – Learning Agility | `Myna_Task_F_Learning_Agility.docx` | Learning reflection and AI-tool disclosure |

The original dataset and technical assignment brief are also included for reference.

## 3. Tools and Technologies

- **Microsoft Excel:** Dataset inspection, data cleaning documentation, summary tables, and dashboard creation.
- **PostgreSQL:** SQL query development and relational data analysis.
- **SQL:** Aggregations, joins, date-based analysis, window functions, and subqueries.
- **ChatGPT:** Assistance with analysis planning, SQL drafting and review, documentation, and written deliverables.

## 4. Data Cleaning and Quality Checks

The cleaned workbook preserves the original source sheets alongside the cleaned datasets and documentation.

### Cleaning decisions

- Removed exact duplicate rows while retaining the first occurrence.
- Retained and flagged missing state, acquisition channel, event timestamp, and chatbot topic values rather than guessing replacements.
- Retained and flagged the event containing the unmatched `user_id` (`U9999`) for investigation.
- Retained and flagged the unrecognised `unknown_event` category.
- Replaced the negative `message_count` value with a blank/NA value and flagged it because message counts cannot be negative.
- Used a `data_quality_flag` column to document outstanding issues.

### Cleaned dataset sizes

| Dataset | Rows after cleaning |
|---|---:|
| Users | 120 |
| Events | 1,380 |
| Chatbot interactions | 450 |

Only exact duplicate rows were removed. Other questionable records were retained where possible for auditability.

## 5. SQL Analysis

The SQL script is written for PostgreSQL and contains seven queries:

1. Count distinct registered users overall and by state.
2. Analyse events by event name and platform.
3. Calculate distinct chatbot users and their percentage of registered users.
4. Calculate monthly active users (MAU).
5. Generate a user-level activity summary.
6. Rank states using the `DENSE_RANK()` window function.
7. Identify users active during their signup month who had no event in the following calendar month.

### Running the SQL queries

1. Create a PostgreSQL database:

   ```sql
   CREATE DATABASE myna_analytics;
   ```

2. Import the following cleaned sheets from `Myna_Task_B_Cleaned_Data_and_Log.xlsx` into PostgreSQL:

   - `users_clean`
   - `events_clean`
   - `chatbot_clean`

3. Ensure that column names and data types are imported correctly. In particular:
   - `signup_date` should be a `DATE`.
   - `event_timestamp` and `interaction_timestamp` should be timestamps.
   - `message_count` should support NULL values.

4. Open `Myna_Task_C_PostgreSQL_Queries.sql` in pgAdmin's Query Tool or another PostgreSQL client.

5. Execute the queries and compare the outputs with `Myna_Task_C_Query_Results.xlsx`.

**Note:** The query-results workbook contains reference outputs calculated from the cleaned workbook. It is not evidence of execution against a live PostgreSQL database. The SQL script should be run against the imported tables to verify the results.

## 6. Key Metrics and Assumptions

| Metric | Definition |
|---|---|
| Registered users | Distinct `user_id` values in `users_clean` |
| Chatbot users | Distinct users with at least one chatbot interaction |
| Monthly Active Users (MAU) | Distinct users with at least one recorded event during a calendar month |
| Chatbot response mix | Interaction counts grouped by `response_status` |
| One-month event-based retention | Signup-month-active users who also recorded at least one event in the following calendar month |

### Important assumptions

- Missing state, channel, and topic values are represented as `Unknown` in relevant summaries.
- The flagged `unknown_event` category remains separate.
- The unmatched event user ID `U9999` is retained for audit but cannot be attributed to a registered user.
- Retention rates are calculated only for cohorts whose following calendar month is fully covered by the available event data. Later cohorts are treated as right-censored rather than automatically classified as non-retained.

## 7. Dashboard

The Excel dashboard is available in:

`Myna_Task_D_Analytics_Dashboard.xlsx`

Open the workbook and select the **Dashboard** worksheet.

It includes KPI cards and six visualisations:

1. User registrations over time.
2. Registered users by state.
3. Events by activity type.
4. Chatbot interactions by topic.
5. Chatbot response status.
6. Monthly active users.

The workbook also includes supporting cleaned datasets, summary tables, and KPI definitions.

## 8. Reproducibility Checklist

To review or reproduce the analysis:

1. Keep the original assignment dataset unchanged.
2. Review the cleaned sheets and cleaning log.
3. Import `users_clean`, `events_clean`, and `chatbot_clean` into PostgreSQL.
4. Execute the SQL script.
5. Compare query outputs with the reference results workbook.
6. Open the Excel dashboard and verify its charts and KPI definitions.
7. Review the assumptions and limitations before interpreting the findings.

## 9. Limitations

The supplied dataset is synthetic and covers a limited period. It does not establish whether chatbot answers resolved users' needs or whether service referrals resulted in access to services.

Some records contain missing or invalid values, and the event taxonomy includes an unrecognised category. Therefore, the findings should be interpreted as descriptive analysis of the supplied practice dataset rather than definitive evidence of programme impact.

Future analysis would benefit from a documented event-tracking specification, chatbot resolution feedback, referral follow-through outcomes, and a longer period of consistently collected activity data.

## 10. AI Tool Disclosure

ChatGPT was used to assist with analysis planning, SQL drafting and review, data-cleaning documentation, dashboard insight interpretation, and preparation of written deliverables.

The outputs were checked against the supplied dataset and assignment requirements. The candidate remains responsible for reviewing the SQL, understanding
