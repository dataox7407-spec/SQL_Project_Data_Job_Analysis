
/*
QUESTION:
What are the top 5 most in-demand skills for remote
Data Analyst job postings?

APPROACH:
1. Create a CTE named remote_job_skills.
2. Join skills_job_dim with job_postings_fact
   using job_id.
3. Filter for remote Data Analyst job postings.
4. Group the records by skill_id.
5. Count the number of job postings associated
   with each skill.
6. Join skills_dim to retrieve the actual skill names.
7. Sort skills by their demand count in descending order.
8. Return the top 5 most demanded skills.
*/

WITH remote_job_skills AS (
    SELECT
        skills_to_job.skill_id,
        COUNT(*) AS skill_count
    FROM
        skills_job_dim AS skills_to_job
    INNER JOIN
        job_postings_fact
        ON job_postings_fact.job_id = skills_to_job.job_id
    WHERE
        job_postings_fact.job_work_from_home = TRUE
        AND job_postings_fact.job_title_short = 'Data Analyst'
    GROUP BY
        skills_to_job.skill_id
)

SELECT
    skills_dim.skill_id,
    skills_dim.skills,
    remote_job_skills.skill_count
FROM
    remote_job_skills
INNER JOIN
    skills_dim
    ON skills_dim.skill_id = remote_job_skills.skill_id
ORDER BY
    remote_job_skills.skill_count DESC
LIMIT 5;
