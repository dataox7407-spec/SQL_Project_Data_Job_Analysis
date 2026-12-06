
/*
QUESTION:
Identify the top 10 highest-paying job postings based on
annual average salary and find the skills required for
each of those jobs.

Display the job details, company name, and associated skills.

APPROACH:
1. Create a CTE named top_paying_jobs to identify the
   10 highest-paying job postings.
2. Retrieve job details, annual average salary, posting
   date, and company name.
3. Use LEFT JOIN to connect job_postings_fact with
   company_dim and retrieve company information.
4. Exclude job postings where the annual average salary
   is NULL.
5. Sort jobs by annual average salary in descending order
   and select the top 10.
6. In the main query, use INNER JOIN with skills_job_dim
   to connect the selected jobs with their skill IDs.
7. Join skills_dim to retrieve the actual skill names.
8. Display all job details along with their associated skills.
9. Sort the final results by annual average salary
   in descending order.
*/

WITH top_paying_jobs AS (
    SELECT 
        job_id,
        job_title,
        job_location,
        salary_year_avg,
        job_posted_date,
        name AS company_name
    FROM 
        job_postings_fact
    LEFT JOIN 
        company_dim 
        ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        salary_year_avg IS NOT NULL 
    ORDER BY 
        salary_year_avg DESC 
    LIMIT 10 
)

SELECT 
    top_paying_jobs.*,
    skills
FROM 
    top_paying_jobs
INNER JOIN 
    skills_job_dim 
    ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN 
    skills_dim 
    ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY 
    salary_year_avg DESC;
