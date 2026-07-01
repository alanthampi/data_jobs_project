SELECT 
    count(distinct jpf.job_id) as skillcount, round(AVG(jpf.salary_year_avg)),
     sd.skills
from 
    job_postings_fact as jpf 
INNER JOIN
    skills_job_dim as sjd ON jpf.job_id = sjd.job_id
INNER JOIN 
    skills_dim as sd ON sd.skill_id = sjd.skill_id
WHERE
    jpf.job_work_from_home = '1' AND
    jpf.salary_year_avg is NOT NULL AND
    jpf.job_title_short = 'Data Analyst'
GROUP BY
    sd.skills
ORDER BY
    skillcount DESC
