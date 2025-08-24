SELECT first_name,
       surname,
       age,
       salary,
       job,
       CASE WHEN salary > 3000 THEN 'High Salary' ELSE 'Normal Salary' END AS salary_level
FROM employee
WHERE (age = (SELECT MIN(age) FROM employee)
       OR age = (SELECT MAX(age) FROM employee))
  AND salary > 2500
ORDER BY age ASC;