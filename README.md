# Data Jobs Project

This project analyzes Data Analyst job postings using SQL and a Power BI dashboard. It loads structured CSV data into a MySQL database, runs analytical queries, and visualizes insights such as top-paying jobs, in-demand skills, and salary trends.

## Project Overview

The workflow includes:
- Loading raw job data from CSV files into MySQL
- Creating the database schema and relationships
- Writing SQL queries to answer business questions
- Building a Power BI report for dashboard-style reporting

## Folder Structure

- [csv_files](csv_files) — Source CSV files used to populate the database
  - company_dim.csv
  - job_postings_fact.csv
  - skills_dim.csv
  - skills_job_dim.csv
- [sql_load](sql_load) — SQL scripts for database and table setup
  - 1_create_database.sql
  - 2_create_tables.sql
  - 3_modify_tables.sql
- [sql_queries](sql_queries) — SQL queries for analysis
  - top_10_jobs.sql
  - top_demanded_skills.sql
  - top_paying_job_skills.sql
  - top_skills_based on salary.sql
  - top_skills_based_on_demand_and_slary.sql
- [Data_Analyst_jobs_Report.pbix](Data_Analyst_jobs_Report.pbix) — Power BI report file

## Database Design

The database contains four main tables:
- company_dim — company information
- skills_dim — skill catalog
- job_postings_fact — job posting details and salary information
- skills_job_dim — many-to-many relationship between jobs and skills

## Prerequisites

Before running the project, make sure you have:
- MySQL Server installed and running
- A MySQL client such as MySQL Workbench or phpMyAdmin
- Power BI Desktop (optional, for opening the report)

## Setup Instructions

1. Create the database
   - Run [sql_load/1_create_database.sql](sql_load/1_create_database.sql)

2. Create the tables
   - Run [sql_load/2_create_tables.sql](sql_load/2_create_tables.sql)

3. Load the CSV data
   - Run [sql_load/3_modify_tables.sql](sql_load/3_modify_tables.sql)
   - Note: this script uses the MySQL upload folder path `C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/`. If your environment differs, update the file paths accordingly.

4. Run analytical queries
   - Open the SQL files in [sql_queries](sql_queries) and execute them in MySQL

5. Open the dashboard
   - Open [Data_Analyst_jobs_Report.pbix](Data_Analyst_jobs_Report.pbix) in Power BI Desktop

## Example Insights Covered

The queries in this project help answer questions such as:
- What are the highest-paying Data Analyst jobs?
- Which skills are most in demand?
- Which skills are associated with the highest salaries?
- How do remote jobs compare in salary and demand?

## Notes

The analysis is focused on Data Analyst roles and uses job posting data with salary and skill information. The SQL files can be extended to explore more job titles, locations, or industries.
