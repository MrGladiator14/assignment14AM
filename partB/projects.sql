/* ======================================================
 * PROJECTS DATABASE SCHEMA
 * ======================================================
 * Purpose: Creates projects table and demonstrates complex JOIN queries
 * Dependencies: Requires employees and departments tables from employees.sql
 * Foreign Keys: projects.lead_emp_id -> employees.employee_id
 */

/* Use the workspace database */
USE my_workspace;

/* ======================================================
 * PROJECTS TABLE
 * Stores project information including budget and timeline
 * ====================================================== */
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    lead_emp_id INT NOT NULL,
    budget DECIMAL(12,2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL
);

/* ======================================================
 * SAMPLE PROJECT DATA
 * 5 projects with different budgets, timelines, and assigned leads
 * ====================================================== */
INSERT INTO projects (project_id, project_name, lead_emp_id, budget, start_date, end_date) VALUES
(1, 'Website Redesign', 101, 50000.00, '2024-01-15', '2024-06-30'),
(2, 'Mobile App Development', 102, 75000.00, '2024-02-01', '2024-09-15'),
(3, 'Database Migration', 103, 35000.00, '2024-03-10', '2024-05-20'),
(4, 'Cloud Infrastructure', 104, 120000.00, '2024-01-01', '2024-12-31'),
(5, 'Security Audit', 105, 25000.00, '2024-04-01', '2024-04-30');

/* ======================================================
 * QUERY 1: 3-TABLE JOIN
 * Shows employee name, department budget, and project budget
 * Demonstrates joining across all three tables
 * ====================================================== */
SELECT 
    e.employee_name,
    d.department_budget,
    p.budget AS project_budget
FROM projects p
JOIN employees e ON p.lead_emp_id = e.employee_id
JOIN departments d ON e.department_id = d.department_id;

/* ======================================================
 * QUERY 2: BUDGET ANALYSIS
 * Shows departments where total project budget exceeds department budget
 * Demonstrates aggregation, grouping, and HAVING clause
 * ====================================================== */
SELECT 
    d.department_name,
    d.department_budget,
    SUM(p.budget) AS total_project_budget,
    (SUM(p.budget) - d.department_budget) AS budget_overage
FROM departments d
JOIN employees e ON d.department_id = e.department_id
JOIN projects p ON e.employee_id = p.lead_emp_id
GROUP BY d.department_id, d.department_name, d.department_budget
HAVING SUM(p.budget) > d.department_budget;
