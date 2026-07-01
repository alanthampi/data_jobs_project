# ----------------questions to be answered------------
# ---------1.what skills are required for the top paying jobs------------------
WITH top_paying_jobs as(
    select 
        job_id,
        cd.name as company_name, 
        job_title,
        salary_year_avg        
    from job_postings_fact as jpf
    left JOIN company_dim as cd ON cd.company_id = jpf.company_id
    where job_title_short = 'Data Analyst'
    and job_location = 'Anywhere' 
    and salary_year_avg is not NULL
    order BY salary_year_avg  DESC
    limit 10
)
select top_paying_jobs.*,skills
from top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
inner JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
ORDER BY salary_year_avg DESC;






































