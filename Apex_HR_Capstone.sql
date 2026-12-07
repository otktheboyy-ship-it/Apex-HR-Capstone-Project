CREATE DATABASE apex_hr;
USE apex_hr;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    office_location VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INT,
    salary DECIMAL(10,2),
    hire_date DATE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments
(dept_id, department_name, office_location)
VALUES
(1, 'Engineering', 'Lagos'),
(2, 'Human Resources', 'Abuja'),
(3, 'Sales', 'Port Harcourt');

INSERT INTO employees
(employee_id, first_name, last_name, email, dept_id, salary, hire_date)
VALUES
(1, 'John', 'Doe', 'john.doe@apex.com', 1, 120000, '2022-01-15'),
(2, 'Mary', 'James', 'mary.james@apex.com', 2, 85000, '2021-03-20'),
(3, 'David', 'Smith', 'david.smith@apex.com', 3, 95000, '2023-05-10'),
(4, 'Sarah', 'Brown', 'sarah.brown@apex.com', 1, 110000, '2022-07-12'),
(5, 'Michael', 'White', 'michael.white@apex.com', 2, 75000, '2020-09-18'),
(6, 'Grace', 'Wilson', 'grace.wilson@apex.com', 3, 105000, '2023-02-14'),
(7, 'Daniel', 'Taylor', 'daniel.taylor@apex.com', 1, 95000, '2021-11-25'),
(8, 'Linda', 'Thomas', 'linda.thomas@apex.com', 2, 90000, '2024-01-08'),
(9, 'Peter', 'Martin', 'peter.martin@apex.com', 3, 80000, '2022-06-30'),
(10, 'Esther', 'Clark', 'esther.clark@apex.com', 1, 130000, '2020-04-05');

SELECT * FROM employees;

SELECT *
FROM employees
WHERE dept_id = 1
AND salary > 90000;

SELECT
departments.department_name,
COUNT(employees.employee_id) AS Total_Headcount,
AVG(employees.salary) AS Average_Salary,
MAX(employees.salary) AS Highest_Salary
FROM departments
JOIN employees
ON departments.dept_id = employees.dept_id
GROUP BY departments.department_name;

SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

CREATE VIEW v_employee_directory AS
SELECT
employees.employee_id,
employees.first_name,
employees.last_name,
employees.email,
employees.salary,
employees.hire_date,
departments.department_name,
departments.office_location
FROM employees
JOIN departments
ON employees.dept_id = departments.dept_id;

SELECT * FROM v_employee_directory;

DELIMITER //

CREATE PROCEDURE GetEmployeesByDept(IN deptID INT)
BEGIN
    SELECT *
    FROM employees
    WHERE dept_id = deptID;
END //

DELIMITER ;

CALL GetEmployeesByDept(1);
