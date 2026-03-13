-- ======================================================
-- SQL INTERVIEW QUESTIONS FOR DATA ENGINEER ROLE (SQLite Version)
-- ======================================================
-- 5 medium-difficulty questions with answers
-- Includes: JOINs, NULL handling, and performance optimization

-- Create and populate tables for testing
CREATE TABLE IF NOT EXISTS employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL,
    department_id INTEGER NOT NULL,
    position TEXT NOT NULL,
    hire_date TEXT NOT NULL,
    salary REAL NOT NULL
);

CREATE TABLE IF NOT EXISTS departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    department_budget REAL NOT NULL,
    manager_id INTEGER
);

CREATE TABLE IF NOT EXISTS projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    lead_emp_id INTEGER NOT NULL,
    budget REAL NOT NULL,
    start_date TEXT NOT NULL,
    end_date TEXT NOT NULL
);

-- Insert sample data
INSERT OR REPLACE INTO employees VALUES
(101, 'John Smith', 1, 'Project Manager', '2020-03-15', 75000.00),
(102, 'Sarah Johnson', 2, 'Lead Developer', '2019-07-22', 85000.00),
(103, 'Mike Chen', 3, 'Database Administrator', '2021-01-10', 70000.00),
(104, 'Emily Davis', 2, 'DevOps Engineer', '2020-11-05', 80000.00),
(105, 'Robert Wilson', 4, 'Security Analyst', '2022-02-28', 65000.00),
(106, 'Lisa Anderson', 1, 'Business Analyst', '2021-06-15', 68000.00),
(107, 'David Martinez', 3, 'Software Developer', '2019-09-10', 75000.00),
(108, 'Jennifer Taylor', 2, 'QA Engineer', '2020-12-01', 62000.00);

INSERT OR REPLACE INTO departments VALUES
(1, 'Project Management', 200000.00, 101),
(2, 'Engineering', 350000.00, 102),
(3, 'IT Operations', 180000.00, 103),
(4, 'Security', 150000.00, 105);

INSERT OR REPLACE INTO projects VALUES
(1, 'Website Redesign', 101, 50000.00, '2024-01-15', '2024-06-30'),
(2, 'Mobile App Development', 102, 75000.00, '2024-02-01', '2024-09-15'),
(3, 'Database Migration', 103, 35000.00, '2024-03-10', '2024-05-20'),
(4, 'Cloud Infrastructure', 104, 120000.00, '2024-01-01', '2024-12-31'),
(5, 'Security Audit', 105, 25000.00, '2024-04-01', '2024-04-30');

-- ======================================================
-- QUESTION 1: JOINs (Medium Difficulty)
-- Question: Find all employees who are NOT leading any projects.
-- Show their name, position, and department name.
-- ======================================================

-- ANSWER 1: LEFT JOIN with NULL check
SELECT 'QUESTION 1 - JOINs:' as query_type;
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

-- ANSWER 2: IFNULL and NULL handling
SELECT 'QUESTION 2 - NULL Handling:' as query_type;
SELECT 
    d.department_name,
    d.department_budget,
    COUNT(e.employee_id) AS employee_count,
    IFNULL(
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
SELECT 'QUESTION 3 - Performance:' as query_type;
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

-- ANSWER 4: IFNULL with subquery
SELECT 'QUESTION 4 - Complex Aggregation:' as query_type;
SELECT 
    d.department_name,
    IFNULL(AVG(p.budget), 0) AS avg_project_budget,
    COUNT(p.project_id) AS project_count
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
LEFT JOIN projects p ON e.employee_id = p.lead_emp_id
GROUP BY d.department_id, d.department_name
HAVING IFNULL(AVG(p.budget), 0) > 50000 OR COUNT(p.project_id) = 0
ORDER BY avg_project_budget DESC;

-- ======================================================
-- QUESTION 5: Date Calculations (Medium Difficulty)
-- Question: Find all projects that overlap with any other project's timeline.
-- Show the overlapping project pairs and their duration overlap in days.
-- ======================================================

-- ANSWER 5: Self-join with date calculations (SQLite version)
SELECT 'QUESTION 5 - Date Calculations:' as query_type;
SELECT 
    p1.project_name AS project1,
    p2.project_name AS project2,
    (julianday(MIN(p1.end_date, p2.end_date)) - julianday(MAX(p1.start_date, p2.start_date))) + 1 AS overlap_days
FROM projects p1
JOIN projects p2 ON p1.project_id < p2.project_id
WHERE p1.start_date <= p2.end_date 
  AND p2.start_date <= p1.end_date
ORDER BY overlap_days DESC;
