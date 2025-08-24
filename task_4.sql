SELECT first_namename,
       surname,
       job,
       salary,
       age,
       CASE WHEN age < 30 THEN 'Young' ELSE 'Others' END AS age_group
FROM employee
WHERE salary > (SELECT AVG(salary) FROM employee)
ORDER BY salary DESC, age ASC;