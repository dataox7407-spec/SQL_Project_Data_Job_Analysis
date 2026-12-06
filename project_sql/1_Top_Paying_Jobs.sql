
/*
QUESTION:
Find the top 10 highest-paying Data Analyst job
opportunities located in India.

Include only jobs with a disclosed annual average salary.
Display job details along with the company name.

APPROACH:
1. Select the required job details and company name.
2. Use LEFT JOIN to combine job_postings_fact
   with company_dim using company_id.
3. Filter jobs to include only Data Analyst roles
   located in India.
4. Exclude jobs where the annual average salary is NULL.
5. Sort the results by annual average salary
   in descending order.
6. Return only the top 10 records.
*/

SELECT 
    job_id,
    job_title,
    job_location,
    salary_year_avg,
    job_posted_date,
    name AS company    
FROM 
    job_postings_fact
LEFT JOIN 
    company_dim 
    ON job_postings_fact.company_id = company_dim.company_id
WHERE 
    job_title_short = 'Data Analyst' 
    AND job_location = 'India'
    AND salary_year_avg IS NOT NULL
ORDER BY 
    salary_year_avg DESC
LIMIT 10;

