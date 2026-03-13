/* ======================================================
 * Employee and Department Database Schema
 * ======================================================
 * Purpose: Creates employee and department tables with sample data
 * Dependencies: None (base tables)
 * Foreign Keys: employees.department_id -> departments.department_id
 *               departments.manager_id -> employees.employee_id
 */

/* Use the workspace database */
USE my_workspace;

/* Drop existing tables if they exist (for clean re-creation) */
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

/* ======================================================
 * EMPLOYEES TABLE
 * Stores employee information including position and salary
 * ====================================================== */
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    position VARCHAR(50) NOT NULL,
    hire_date DATE NOT NULL,
    salary DECIMAL(10,2) NOT NULL
);

/* ======================================================
 * DEPARTMENTS TABLE
 * Stores department information and budget allocation
 * ====================================================== */
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    department_budget DECIMAL(12,2) NOT NULL,
    manager_id INT
);

/* ======================================================
 * SAMPLE EMPLOYEE DATA
 * 8 employees across 4 different departments
 * ====================================================== */
INSERT INTO employees (employee_id, employee_name, department_id, position, hire_date, salary) VALUES
(101, 'John Smith', 1, 'Project Manager', '2020-03-15', 75000.00),
(102, 'Sarah Johnson', 2, 'Lead Developer', '2019-07-22', 85000.00),
(103, 'Mike Chen', 3, 'Database Administrator', '2021-01-10', 70000.00),
(104, 'Emily Davis', 2, 'DevOps Engineer', '2020-11-05', 80000.00),
(105, 'Robert Wilson', 4, 'Security Analyst', '2022-02-28', 65000.00),
(106, 'Lisa Anderson', 1, 'Business Analyst', '2021-06-15', 68000.00),
(107, 'David Martinez', 3, 'Software Developer', '2019-09-10', 75000.00),
(108, 'Jennifer Taylor', 2, 'QA Engineer', '2020-12-01', 62000.00);

/* ======================================================
 * SAMPLE DEPARTMENT DATA
 * 4 departments with allocated budgets and assigned managers
 * ====================================================== */
INSERT INTO departments (department_id, department_name, department_budget, manager_id) VALUES
(1, 'Project Management', 200000.00, 101),
(2, 'Engineering', 350000.00, 102),
(3, 'IT Operations', 180000.00, 103),
(4, 'Security', 150000.00, 105);

/* ======================================================
 * FOREIGN KEY CONSTRAINTS
 * Establishes relationships between tables
 * ====================================================== */
/* Link employees to their departments */
ALTER TABLE employees ADD CONSTRAINT fk_employee_department 
FOREIGN KEY (department_id) REFERENCES departments(department_id);

/* Link departments to their managers (SET NULL if manager is deleted) */
ALTER TABLE departments ADD CONSTRAINT fk_department_manager 
FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
ON DELETE SET NULL;

/* Drop foreign key constraints */
/* ALTER TABLE employees */
/* DROP FOREIGN KEY fk_employee_department; */
