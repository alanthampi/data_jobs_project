



# ----------------questions to be answered------------
# ---------1.what are the top paying jobs for my role------------------
select 
    job_id,
    cd.name as company_name, 
    job_title,
    job_via,
    job_schedule_type,
    job_location,
    salary_year_avg,
    job_posted_date        
from job_postings_fact as jpf
left JOIN company_dim as cd ON cd.company_id = jpf.company_id
where job_title_short = 'Data Analyst'
and job_location = 'Anywhere' 
and salary_year_avg is not NULL
order BY salary_year_avg  DESC;


