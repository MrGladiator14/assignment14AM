-- ======================================================
-- SQL INTERVIEW QUESTIONS FOR DATA ENGINEER ROLE
-- ======================================================
-- 5 medium-difficulty questions with answers
-- Includes: JOINs, NULL handling, and performance optimization

USE my_workspace;

-- ======================================================
-- QUESTION 1: JOINs (Medium Difficulty)
-- Question: Find all employees who are NOT leading any projects.
-- Show their name, position, and department name.
-- ======================================================

-- ANSWER 1: LEFT JOIN with NULL check
SELECT 
    e.employee_name,
    e.position,
    d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
LEFT JOIN projects p ON e.employee_id = p.lead_emp_id
WHERE p.lead_emp_id IS NULL;

-- ======================================================
-- QUESTION 2: NULL Handling (Medium Difficulty)
-- Question: Find departments that do NOT have a manager assigned.
-- Show department name, budget, and count of employees in that department.
-- ======================================================

-- ANSWER 2: COALESCE and NULL handling
SELECT 
    d.department_name,
    d.department_budget,
    COUNT(e.employee_id) AS employee_count,
    COALESCE(
        (SELECT employee_name FROM employees WHERE employee_id = d.manager_id),
        'No Manager Assigned'
    ) AS manager_name
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
WHERE d.manager_id IS NULL
GROUP BY d.department_id, d.department_name, d.department_budget, d.manager_id;

-- ======================================================
-- QUESTION 3: Performance (Medium Difficulty)
-- Question: Find the top 2 highest-paid employees in each department.
-- Optimize for performance on large datasets.
-- ======================================================

-- ANSWER 3: Window function for performance
WITH ranked_employees AS (
    SELECT 
        e.employee_name,
        e.position,
        e.salary,
        d.department_name,
        ROW_NUMBER() OVER (PARTITION BY e.department_id ORDER BY e.salary DESC) AS salary_rank
    FROM employees e
    JOIN departments d ON e.department_id = d.department_id
)
SELECT 
    employee_name,
    position,
    salary,
    department_name
FROM ranked_employees
WHERE salary_rank <= 2
ORDER BY department_name, salary DESC;

-- ======================================================
-- QUESTION 4: Complex Aggregation (Medium Difficulty)
-- Question: Calculate the average project budget per department 
-- and show departments where the average exceeds $50,000.
-- Include departments with no projects (show 0 as average).
-- ======================================================

-- ANSWER 4: COALESCE with subquery
SELECT 
    d.department_name,
    COALESCE(AVG(p.budget), 0) AS avg_project_budget,
    COUNT(p.project_id) AS project_count
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
LEFT JOIN projects p ON e.employee_id = p.lead_emp_id
GROUP BY d.department_id, d.department_name
HAVING COALESCE(AVG(p.budget), 0) > 50000 OR COUNT(p.project_id) = 0
ORDER BY avg_project_budget DESC;

-- ======================================================
-- QUESTION 5: Date Calculations (Medium Difficulty)
-- Question: Find all projects that overlap with any other project's timeline.
-- Show the overlapping project pairs and their duration overlap in days.
-- ======================================================

-- ANSWER 5: Self-join with date calculations
SELECT 
    p1.project_name AS project1,
    p2.project_name AS project2,
    DATEDIFF(
        LEAST(p1.end_date, p2.end_date),
        GREATEST(p1.start_date, p2.start_date)
    ) + 1 AS overlap_days
FROM projects p1
JOIN projects p2 ON p1.project_id < p2.project_id
WHERE p1.start_date <= p2.end_date 
  AND p2.start_date <= p1.end_date
ORDER BY overlap_days DESC;
-- ALTER USER 'bryson'@'localhost' IDENTIFIED BY '1234';