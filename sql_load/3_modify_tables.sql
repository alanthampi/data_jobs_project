
use sql_course;
-- NOTE: This has been updated from the video to fix issues with encoding
LOAD DATA  INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/company_dim.csv'
INTO TABLE company_dim
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA  INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/skills_dim.csv'
INTO TABLE skills_dim
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/job_postings_fact.csv'
INTO TABLE job_postings_fact
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
job_id,
company_id,
job_title_short,
job_title,
job_location,
job_via,
job_schedule_type,
@job_work_from_home,
search_location,
job_posted_date,
@job_no_degree_mention,
@job_health_insurance,
job_country,
salary_rate,
@salary_year_avg,
@salary_hour_avg
)
SET 
job_work_from_home = (@job_work_from_home = 'True'),
job_no_degree_mention = (@job_no_degree_mention = 'True'),
job_health_insurance = (@job_health_insurance = 'True'),
salary_year_avg = NULLIF(@salary_year_avg, ''),
salary_hour_avg = NULLIF(@salary_hour_avg, '');

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/skills_job_dim.csv'
INTO TABLE skills_job_dim
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


SELECT * from skills_job_dim
;
use sql_course;