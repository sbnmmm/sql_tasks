SELECT job,
       COUNT(*) AS employee_count,
       AVG(salary) AS average_salary,
       MAX(salary) AS highest_salary,
       MIN(salary) AS lowest_salary
FROM employee
GROUP BY job
HAVING COUNT(*) > 2
ORDER BY average_salary DESC;
