
--top skill by the average salary they give 

SELECT 
    round(AVG(salary_year_avg),0) as avg_salary,skills,
     COUNT(DISTINCT jpf.job_id) AS job_count
FROM
    job_postings_fact as jpf
INNER JOIN 
    skills_job_dim as sjd on sjd.job_id = jpf.job_id
INNER JOIN
    skills_dim as sd on sd.skill_id = sjd.skill_id
WHERE
    jpf.job_title_short = 'Data Analyst' -- not neede in power bi
    AND jpf.salary_year_avg is NOT NULL
    AND job_work_from_home = '1'
    
GROUP BY 
    skills
ORDER BY
    avg_salary desc
LIMIT 25;

/*
Specialized big data technologies command the highest salaries among remote Data Analyst positions.
Machine learning and cloud platforms significantly increase earning potential.
Python's ecosystem (Pandas, NumPy, Scikit-learn, PySpark) is strongly associated with premium salaries.
Version control and DevOps tools indicate that high-paying analysts increasingly collaborate within software engineering environments.
Traditional BI tools are baseline requirements, while advanced data engineering and machine learning skills distinguish top-paying roles.
*/