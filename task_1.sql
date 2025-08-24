SELECT first_name,
       surname,
       job,
       salary,
       age,
       CASE 
           WHEN salary > 4000 THEN 'Very High'
           WHEN salary BETWEEN (SELECT AVG(salary) FROM employee) AND 4000 THEN 'Medium'
           ELSE 'Low'
       END AS salary_category,
       CASE 
           WHEN job IN ('Developer', 'Manager') THEN 'Important Position'
           ELSE 'Other Position'
       END AS job_type
FROM employee
WHERE age < 40
  AND salary > (SELECT AVG(salary) FROM employee)
ORDER BY salary DESC, age ASC;