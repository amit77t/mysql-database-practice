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

SELECT * FROM employees;
SELECT name FROM employees;
SELECT name , salary FROM employees;
SELECT id , department FROM employees;
SELECT name, age, city FROM employees;
SELECT department FROM employees;
SELECT salary, name FROM employees;
SELECT id, name, department, salary, age, city FROM employees;