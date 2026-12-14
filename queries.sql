CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30),
    salary INT,
    age INT,
    city VARCHAR(50)
);

INSERT INTO employees VALUES
(1, 'Amit', 'IT', 35000, 23, 'Mumbai'),
(2, 'Rahul', 'HR', 25000, 25, 'Delhi'),
(3, 'Priya', 'IT', 50000, 27, 'Mumbai'),
(4, 'Neha', 'Sales', 30000, 24, 'Pune'),
(5, 'Rohit', 'IT', 45000, 26, 'Delhi'),
(6, 'Anjali', 'HR', 28000, 23, 'Pune'),
(7, 'Karan', 'Sales', 40000, 28, 'Mumbai'),
(8, 'Sneha', 'IT', 60000, 29, 'Bangalore'),
(9, 'Vikas', 'HR', 25000, 24, 'Delhi'),
(10, 'Pooja', 'Sales', 35000, 26, 'Mumbai'),
(11, 'Arjun', 'IT', 45000, 25, 'Pune'),
(12, 'Riya', 'Finance', 55000, 27, 'Mumbai');


Day 1 practice sheet
Basic SELECT practice




 1. Display all employee records.
 2. Display only employee names.
 3. Display employee names and salaries.
 4. Display employee IDs and departments.
 5. Display employee names, ages and cities.
 6. Display only the department column.
 7. Display salaries followed by employee names.
 8. Display all columns without using the * symbol.

    
SELECT * FROM employees;
SELECT name FROM employees;
SELECT name, salary FROM employees;
SELECT id, department FROM employees;
SELECT name, age, city FROM employees;
SELECT department FROM employees;
SELECT salary, name FROM employees;
SELECT id, name, department, salary, age, city FROM employees;

OUTPUT
+----+--------+------------+--------+------+-----------+
| id | name   | department | salary | age  | city      |
+----+--------+------------+--------+------+-----------+
|  1 | Amit   | IT         |  35000 |   23 | Mumbai    |
|  2 | Rahul  | HR         |  25000 |   25 | Delhi     |
|  3 | Priya  | IT         |  50000 |   27 | Mumbai    |
|  4 | Neha   | Sales      |  30000 |   24 | Pune      |
|  5 | Rohit  | IT         |  45000 |   26 | Delhi     |
|  6 | Anjali | HR         |  28000 |   23 | Pune      |
|  7 | Karan  | Sales      |  40000 |   28 | Mumbai    |
|  8 | Sneha  | IT         |  60000 |   29 | Bangalore |
|  9 | Vikas  | HR         |  25000 |   24 | Delhi     |
| 10 | Pooja  | Sales      |  35000 |   26 | Mumbai    |
| 11 | Arjun  | IT         |  45000 |   25 | Pune      |
| 12 | Riya   | Finance    |  55000 |   27 | Mumbai    |
+----+--------+------------+--------+------+-----------+
+--------+
| name   |
+--------+
| Amit   |
| Rahul  |
| Priya  |
| Neha   |
| Rohit  |
| Anjali |
| Karan  |
| Sneha  |
| Vikas  |
| Pooja  |
| Arjun  |
| Riya   |
+--------+
+--------+--------+
| name   | salary |
+--------+--------+
| Amit   |  35000 |
| Rahul  |  25000 |
| Priya  |  50000 |
| Neha   |  30000 |
| Rohit  |  45000 |
| Anjali |  28000 |
| Karan  |  40000 |
| Sneha  |  60000 |
| Vikas  |  25000 |
| Pooja  |  35000 |
| Arjun  |  45000 |
| Riya   |  55000 |
+--------+--------+
+----+------------+
| id | department |
+----+------------+
|  1 | IT         |
|  2 | HR         |
|  3 | IT         |
|  4 | Sales      |
|  5 | IT         |
|  6 | HR         |
|  7 | Sales      |
|  8 | IT         |
|  9 | HR         |
| 10 | Sales      |
| 11 | IT         |
| 12 | Finance    |
+----+------------+
+--------+------+-----------+
| name   | age  | city      |
+--------+------+-----------+
| Amit   |   23 | Mumbai    |
| Rahul  |   25 | Delhi     |
| Priya  |   27 | Mumbai    |
| Neha   |   24 | Pune      |
| Rohit  |   26 | Delhi     |
| Anjali |   23 | Pune      |
| Karan  |   28 | Mumbai    |
| Sneha  |   29 | Bangalore |
| Vikas  |   24 | Delhi     |
| Pooja  |   26 | Mumbai    |
| Arjun  |   25 | Pune      |
| Riya   |   27 | Mumbai    |
+--------+------+-----------+
+------------+
| department |
+------------+
| IT         |
| HR         |
| IT         |
| Sales      |
| IT         |
| HR         |
| Sales      |
| IT         |
| HR         |
| Sales      |
| IT         |
| Finance    |
+------------+
+--------+--------+
| salary | name   |
+--------+--------+
|  35000 | Amit   |
|  25000 | Rahul  |
|  50000 | Priya  |
|  30000 | Neha   |
|  45000 | Rohit  |
|  28000 | Anjali |
|  40000 | Karan  |
|  60000 | Sneha  |
|  25000 | Vikas  |
|  35000 | Pooja  |
|  45000 | Arjun  |
|  55000 | Riya   |
+--------+--------+
+----+--------+------------+--------+------+-----------+
| id | name   | department | salary | age  | city      |
+----+--------+------------+--------+------+-----------+
|  1 | Amit   | IT         |  35000 |   23 | Mumbai    |
|  2 | Rahul  | HR         |  25000 |   25 | Delhi     |
|  3 | Priya  | IT         |  50000 |   27 | Mumbai    |
|  4 | Neha   | Sales      |  30000 |   24 | Pune      |
|  5 | Rohit  | IT         |  45000 |   26 | Delhi     |
|  6 | Anjali | HR         |  28000 |   23 | Pune      |
|  7 | Karan  | Sales      |  40000 |   28 | Mumbai    |
|  8 | Sneha  | IT         |  60000 |   29 | Bangalore |
|  9 | Vikas  | HR         |  25000 |   24 | Delhi     |
| 10 | Pooja  | Sales      |  35000 |   26 | Mumbai    |
| 11 | Arjun  | IT         |  45000 |   25 | Pune      |
| 12 | Riya   | Finance    |  55000 |   27 | Mumbai    |
+----+--------+------------+--------+------+-----------+
