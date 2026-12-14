-- MySQL Practice: WHERE clause (employees table, 15 questions)
-- Run the whole file from top to bottom.

-- Setup: creates the practice database, table and sample data.
-- Note: re-running this file deletes and recreates the employees table.

CREATE DATABASE IF NOT EXISTS mysql_practice;
USE mysql_practice;

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    id         INT PRIMARY KEY,
    name       VARCHAR(50) NOT NULL,
    department VARCHAR(30) NOT NULL,
    salary     INT         NOT NULL,
    age        INT         NOT NULL,
    city       VARCHAR(50) NOT NULL
);

INSERT INTO employees (id, name, department, salary, age, city) VALUES
    (1,  'Amit',   'IT',      35000, 23, 'Mumbai'),
    (2,  'Rahul',  'HR',      25000, 25, 'Delhi'),
    (3,  'Priya',  'IT',      50000, 27, 'Mumbai'),
    (4,  'Neha',   'Sales',   30000, 24, 'Pune'),
    (5,  'Rohit',  'IT',      45000, 26, 'Delhi'),
    (6,  'Anjali', 'HR',      28000, 23, 'Pune'),
    (7,  'Karan',  'Sales',   40000, 28, 'Mumbai'),
    (8,  'Sneha',  'IT',      60000, 29, 'Bangalore'),
    (9,  'Vikas',  'HR',      25000, 24, 'Delhi'),
    (10, 'Pooja',  'Sales',   35000, 26, 'Mumbai'),
    (11, 'Arjun',  'IT',      45000, 25, 'Pune'),
    (12, 'Riya',   'Finance', 55000, 27, 'Mumbai');

SELECT * FROM employees;
/* Output:
+----+--------+------------+--------+-----+-----------+
| id | name   | department | salary | age | city      |
+----+--------+------------+--------+-----+-----------+
|  1 | Amit   | IT         |  35000 |  23 | Mumbai    |
|  2 | Rahul  | HR         |  25000 |  25 | Delhi     |
|  3 | Priya  | IT         |  50000 |  27 | Mumbai    |
|  4 | Neha   | Sales      |  30000 |  24 | Pune      |
|  5 | Rohit  | IT         |  45000 |  26 | Delhi     |
|  6 | Anjali | HR         |  28000 |  23 | Pune      |
|  7 | Karan  | Sales      |  40000 |  28 | Mumbai    |
|  8 | Sneha  | IT         |  60000 |  29 | Bangalore |
|  9 | Vikas  | HR         |  25000 |  24 | Delhi     |
| 10 | Pooja  | Sales      |  35000 |  26 | Mumbai    |
| 11 | Arjun  | IT         |  45000 |  25 | Pune      |
| 12 | Riya   | Finance    |  55000 |  27 | Mumbai    |
+----+--------+------------+--------+-----+-----------+
*/


-- ==========================
-- Level 1: Basics
-- ==========================

-- 1. Find all employees in the IT department.
SELECT * FROM employees
WHERE department = 'IT';
/* Output:
+----+-------+------------+--------+-----+-----------+
| id | name  | department | salary | age | city      |
+----+-------+------------+--------+-----+-----------+
|  1 | Amit  | IT         |  35000 |  23 | Mumbai    |
|  3 | Priya | IT         |  50000 |  27 | Mumbai    |
|  5 | Rohit | IT         |  45000 |  26 | Delhi     |
|  8 | Sneha | IT         |  60000 |  29 | Bangalore |
| 11 | Arjun | IT         |  45000 |  25 | Pune      |
+----+-------+------------+--------+-----+-----------+
*/

-- 2. Find employees whose salary is greater than 30000.
SELECT * FROM employees
WHERE salary > 30000;
/* Output:
+----+-------+------------+--------+-----+-----------+
| id | name  | department | salary | age | city      |
+----+-------+------------+--------+-----+-----------+
|  1 | Amit  | IT         |  35000 |  23 | Mumbai    |
|  3 | Priya | IT         |  50000 |  27 | Mumbai    |
|  5 | Rohit | IT         |  45000 |  26 | Delhi     |
|  7 | Karan | Sales      |  40000 |  28 | Mumbai    |
|  8 | Sneha | IT         |  60000 |  29 | Bangalore |
| 10 | Pooja | Sales      |  35000 |  26 | Mumbai    |
| 11 | Arjun | IT         |  45000 |  25 | Pune      |
| 12 | Riya  | Finance    |  55000 |  27 | Mumbai    |
+----+-------+------------+--------+-----+-----------+
*/

-- 3. Find employees whose age is less than 25.
SELECT * FROM employees
WHERE age < 25;
/* Output:
+----+--------+------------+--------+-----+--------+
| id | name   | department | salary | age | city   |
+----+--------+------------+--------+-----+--------+
|  1 | Amit   | IT         |  35000 |  23 | Mumbai |
|  4 | Neha   | Sales      |  30000 |  24 | Pune   |
|  6 | Anjali | HR         |  28000 |  23 | Pune   |
|  9 | Vikas  | HR         |  25000 |  24 | Delhi  |
+----+--------+------------+--------+-----+--------+
*/

-- 4. Display the names of employees who live in Mumbai.
SELECT name FROM employees
WHERE city = 'Mumbai';
/* Output:
+-------+
| name  |
+-------+
| Amit  |
| Priya |
| Karan |
| Pooja |
| Riya  |
+-------+
*/

-- 5. Find employees whose salary is exactly 45000.
SELECT * FROM employees
WHERE salary = 45000;
/* Output:
+----+-------+------------+--------+-----+-------+
| id | name  | department | salary | age | city  |
+----+-------+------------+--------+-----+-------+
|  5 | Rohit | IT         |  45000 |  26 | Delhi |
| 11 | Arjun | IT         |  45000 |  25 | Pune  |
+----+-------+------------+--------+-----+-------+
*/

-- ==========================
-- Level 2: Intermediate
-- ==========================

-- 6. Display names and salaries of employees earning at least 40000.
SELECT name, salary FROM employees
WHERE salary >= 40000;
/* Output:
+-------+--------+
| name  | salary |
+-------+--------+
| Priya |  50000 |
| Rohit |  45000 |
| Karan |  40000 |
| Sneha |  60000 |
| Arjun |  45000 |
| Riya  |  55000 |
+-------+--------+
*/

-- 7. Find employees who do not belong to the HR department.
SELECT * FROM employees
WHERE department != 'HR';
/* Output:
+----+-------+------------+--------+-----+-----------+
| id | name  | department | salary | age | city      |
+----+-------+------------+--------+-----+-----------+
|  1 | Amit  | IT         |  35000 |  23 | Mumbai    |
|  3 | Priya | IT         |  50000 |  27 | Mumbai    |
|  4 | Neha  | Sales      |  30000 |  24 | Pune      |
|  5 | Rohit | IT         |  45000 |  26 | Delhi     |
|  7 | Karan | Sales      |  40000 |  28 | Mumbai    |
|  8 | Sneha | IT         |  60000 |  29 | Bangalore |
| 10 | Pooja | Sales      |  35000 |  26 | Mumbai    |
| 11 | Arjun | IT         |  45000 |  25 | Pune      |
| 12 | Riya  | Finance    |  55000 |  27 | Mumbai    |
+----+-------+------------+--------+-----+-----------+
*/

-- 8. Display names and cities of employees who do not live in Delhi.
SELECT name, city FROM employees
WHERE city != 'Delhi';
/* Output:
+--------+-----------+
| name   | city      |
+--------+-----------+
| Amit   | Mumbai    |
| Priya  | Mumbai    |
| Neha   | Pune      |
| Anjali | Pune      |
| Karan  | Mumbai    |
| Sneha  | Bangalore |
| Pooja  | Mumbai    |
| Arjun  | Pune      |
| Riya   | Mumbai    |
+--------+-----------+
*/

-- 9. Find employees whose age is at most 26.
SELECT * FROM employees
WHERE age <= 26;
/* Output:
+----+--------+------------+--------+-----+--------+
| id | name   | department | salary | age | city   |
+----+--------+------------+--------+-----+--------+
|  1 | Amit   | IT         |  35000 |  23 | Mumbai |
|  2 | Rahul  | HR         |  25000 |  25 | Delhi  |
|  4 | Neha   | Sales      |  30000 |  24 | Pune   |
|  5 | Rohit  | IT         |  45000 |  26 | Delhi  |
|  6 | Anjali | HR         |  28000 |  23 | Pune   |
|  9 | Vikas  | HR         |  25000 |  24 | Delhi  |
| 10 | Pooja  | Sales      |  35000 |  26 | Mumbai |
| 11 | Arjun  | IT         |  45000 |  25 | Pune   |
+----+--------+------------+--------+-----+--------+
*/

-- 10. Display names and departments of employees earning less than 35000.
SELECT name, department FROM employees
WHERE salary < 35000;
/* Output:
+--------+------------+
| name   | department |
+--------+------------+
| Rahul  | HR         |
| Neha   | Sales      |
| Anjali | HR         |
| Vikas  | HR         |
+--------+------------+
*/

-- ==========================
-- Level 3: Problem-solving
-- ==========================

-- 11. Find employees whose ID is greater than 7. Return only name and salary.
SELECT name, salary FROM employees
WHERE id > 7;
/* Output:
+-------+--------+
| name  | salary |
+-------+--------+
| Sneha |  60000 |
| Vikas |  25000 |
| Pooja |  35000 |
| Arjun |  45000 |
| Riya  |  55000 |
+-------+--------+
*/

-- 12. Junior employees are those younger than 25. Retrieve their names and ages.
SELECT name, age FROM employees
WHERE age < 25;
/* Output:
+--------+-----+
| name   | age |
+--------+-----+
| Amit   |  23 |
| Neha   |  24 |
| Anjali |  23 |
| Vikas  |  24 |
+--------+-----+
*/

-- 13. Management wants to review employees earning 45000 or more. Return IDs, names and salaries.
SELECT id, name, salary FROM employees
WHERE salary >= 45000;
/* Output:
+----+-------+--------+
| id | name  | salary |
+----+-------+--------+
|  3 | Priya |  50000 |
|  5 | Rohit |  45000 |
|  8 | Sneha |  60000 |
| 11 | Arjun |  45000 |
| 12 | Riya  |  55000 |
+----+-------+--------+
*/

-- 14. Find all employees who are not from the Sales department.
SELECT * FROM employees
WHERE department != 'Sales';
/* Output:
+----+--------+------------+--------+-----+-----------+
| id | name   | department | salary | age | city      |
+----+--------+------------+--------+-----+-----------+
|  1 | Amit   | IT         |  35000 |  23 | Mumbai    |
|  2 | Rahul  | HR         |  25000 |  25 | Delhi     |
|  3 | Priya  | IT         |  50000 |  27 | Mumbai    |
|  5 | Rohit  | IT         |  45000 |  26 | Delhi     |
|  6 | Anjali | HR         |  28000 |  23 | Pune      |
|  8 | Sneha  | IT         |  60000 |  29 | Bangalore |
|  9 | Vikas  | HR         |  25000 |  24 | Delhi     |
| 11 | Arjun  | IT         |  45000 |  25 | Pune      |
| 12 | Riya   | Finance    |  55000 |  27 | Mumbai    |
+----+--------+------------+--------+-----+-----------+
*/

-- 15. Find employees whose salary is not equal to 25000. Return only names and salaries.
SELECT name, salary FROM employees
WHERE salary != 25000;
/* Output:
+--------+--------+
| name   | salary |
+--------+--------+
| Amit   |  35000 |
| Priya  |  50000 |
| Neha   |  30000 |
| Rohit  |  45000 |
| Anjali |  28000 |
| Karan  |  40000 |
| Sneha  |  60000 |
| Pooja  |  35000 |
| Arjun  |  45000 |
| Riya   |  55000 |
+--------+--------+
*/
