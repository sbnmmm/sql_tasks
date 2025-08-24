SELECT first_name,
       surname,
       job,
       salary,
       CASE 
           WHEN salary > 2600 THEN 'Premium'
           WHEN salary BETWEEN 2500 AND 2600 THEN 'Medium'
           ELSE 'Normal'
       END AS salary_category
FROM employee
WHERE job = 'Developer'
  AND salary > (SELECT AVG(salary) FROM employee)
ORDER BY salary DESC, first_name ASC;