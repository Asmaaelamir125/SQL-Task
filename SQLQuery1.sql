--1.Create a new database named "CompanyDB."
CREATE DATABASE CompanyDB 
GO
USE CompanyDB  
GO
--2.Create a schema named "Sales" within the "CompanyDB" database.
CREATE schema Sales
GO
--3.Create a table named "employees" with columns
CREATE SEQUENCE Sales.Employees
START WITH 1
INCREMENT BY 1;

CREATE TABLE Sales.employees1 (
    employee_id INT DEFAULT NEXT VALUE FOR Sales.Employees PRIMARY KEY,
    first_name NVARCHAR(50),
    last_name NVARCHAR(50),
    salary DECIMAL(10,2)
);

--4.Alter the "employees" table to add a new column named "hire_date" with the data type DATE.
Alter TABLE Sales.employees1 
ADD hire_date DATE;

--5.Add mock data to this table using Mockaroo.
--SELECT * FROM Sales.employees1;
--SELECT COUNT(*) AS TotalRows FROM Sales.employees1;

--DATA MANIPULATION Exercises:
--1.Select all columns from the "employees" table.
SELECT * 
FROM Sales.employees1;

--2.Retrieve only the "first_name" and "last_name" columns from the "employees" table.
SELECT first_name, last_name 
FROM Sales.employees1;

--3.Retrieve "full name" as a one column from "first_name" and "last_name" columns from the "employees" table.
SELECT first_name + ' ' + last_name as full_name 
FROM Sales.employees1;

--4.Show the average salary of all employees. (Use AVG() function)
SELECT AVG(salary) as [average salary]
FROM Sales.employees1;

--5.Select employees whose salary is greater than 50000.
SELECT employee_id ,first_name + ' ' + last_name as full_name, salary
from Sales.employees1
where salary > 50000;

--6.Retrieve employees hired in the year 2020.
SELECT employee_id ,first_name + ' ' + last_name as full_name 
FROM Sales.employees1
WHERE YEAR(hire_date) = 2020;

--7.List employees whose last names start with 'S'.
SELECT *
FROM Sales.employees1
where last_name like 's%'

--8.Display the top 10 highest-paid employees.
SELECT top 10 employee_id ,first_name + ' ' + last_name as full_name ,salary
FROM Sales.employees1
order by salary DESC ;

--9.Find employees with salaries between 40000 and 60000.
SELECT employee_id ,first_name + ' ' + last_name as full_name ,salary
FROM Sales.employees1
where salary between 40000 and 60000;

--10.Show employees with names containing the substring 'man'.
SELECT employee_id, first_name + ' ' + last_name AS full_name
FROM Sales.employees1
WHERE first_name LIKE '%man%' OR last_name LIKE '%man%';

--11.Display employees with a NULL value in the "hire_date" column.
SELECT employee_id, first_name + ' ' + last_name AS full_name, salary
FROM Sales.employees1
WHERE hire_date IS NULL;

--12.Select employees with a salary in the set (40000, 45000, 50000).
SELECT employee_id, first_name + ' ' + last_name AS full_name, salary
FROM Sales.employees1
where salary IN(40000, 45000, 50000);

--13.Retrieve employees hired between '2020-01-01' and '2021-01-01'.
SELECT employee_id ,first_name + ' ' + last_name as full_name ,hire_date
FROM Sales.employees1
where hire_date between '2020-01-01' and '2021-01-01';

--14.List employees with salaries in descending order.
SELECT employee_id ,first_name + ' ' + last_name as full_name ,salary
FROM Sales.employees1
order by salary desc ;

--15.Show the first 5 employees ordered by "last_name" in ascending order.
SELECT top 5 employee_id ,last_name 
FROM Sales.employees1
order by last_name ;

--16.Display employees with a salary greater than 55000 and hired in 2020.
SELECT employee_id, first_name + ' ' + last_name AS full_name, salary, hire_date
FROM Sales.employees1
WHERE salary > 55000
AND YEAR(hire_date) = 2020;

--17.Select employees whose first name is 'John' or 'Jane'.
SELECT first_name
FROM Sales.employees1
WHERE first_name IN ('John', 'Jane');

--18.List employees with a salary ≤ 55000 and a hire date after '2022-01-01'.
SELECT employee_id, first_name + ' ' + last_name AS full_name, salary, hire_date
FROM Sales.employees1
WHERE salary <= 55000
AND hire_date > '2022-01-01';

--19.Retrieve employees with a salary greater than the average salary.
SELECT employee_id, first_name + ' ' + last_name AS full_name, salary
FROM Sales.employees1
WHERE salary > (SELECT AVG(salary) FROM Sales.employees1);

--20.Display the 3rd to 7th highest-paid employees. (Use OFFSET and FETCH)
SELECT employee_id, first_name + ' ' + last_name AS full_name, salary
FROM Sales.employees1
ORDER BY salary DESC
OFFSET 2 ROWS FETCH NEXT 5 ROWS ONLY;


--21.List employees hired after '2021-01-01' in alphabetical order.
SELECT employee_id, first_name, hire_date
FROM Sales.employees1
WHERE hire_date > '2021-01-01'
ORDER BY first_name ;


--22.Retrieve employees with a salary > 50000 and last name not starting with 'A'.
SELECT employee_id, last_name, salary 
FROM Sales.employees1
WHERE salary > 50000
AND last_name NOT LIKE 'A%';

--23.Display employees with a salary that is not NULL.
SELECT employee_id, first_name + ' ' + last_name AS full_name, salary
FROM Sales.employees1
WHERE salary IS NOT NULL;

--24.Show employees with names containing 'e' or 'i' and a salary > 45000.
SELECT employee_id, first_name + ' ' + last_name AS full_name, salary
FROM Sales.employees1
WHERE (first_name LIKE '%e%' 
OR first_name LIKE '%i%'
OR last_name LIKE '%e%' 
OR last_name LIKE '%i%')
AND salary > 45000;


--JOIN-RELATED EXERCISES
--25.Create a new table named "departments" with columns
CREATE TABLE Sales.departments (
    department_id INT PRIMARY KEY,
    department_name NVARCHAR(50),
    manager_id INT REFERENCES Sales.employees1(employee_id)
);

--26.Assign each employee to a department by creating a "department_id" column in "employees" and making it a foreign key referencing "departments".department_id.
ALTER TABLE Sales.employees1
ADD department_id INT;

ALTER TABLE Sales.employees1
ADD CONSTRAINT FK_emp_dept
FOREIGN KEY (department_id) REFERENCES Sales.departments(department_id);


--27.Retrieve all employees with their department names (Use INNER JOIN).
SELECT e.employee_id, e.first_name + ' ' + e.last_name AS full_name, d.department_name
FROM Sales.employees1 e JOIN Sales.departments d
ON e.department_id = d.department_id;

--28.Retrieve employees who don’t belong to any department (Use LEFT JOIN and check for NULL).
SELECT e.employee_id, e.first_name + ' ' + e.last_name AS full_name, e.department_id
FROM Sales.employees1 e LEFT JOIN Sales.departments d
ON e.department_id = d.department_id
WHERE d.department_id IS NULL;


--29.Show all departments and their employee count (Use JOIN and GROUP BY).
SELECT d.department_name, COUNT(e.employee_id) AS employee_count
FROM Sales.departments d LEFT JOIN Sales.employees1 e
ON d.department_id = e.department_id
GROUP BY d.department_name;



--30.Retrieve the highest-paid employee in each department (Use JOIN and MAX(salary)).
SELECT d.department_name, e.employee_id, e.first_name + ' ' + e.last_name AS full_name, e.salary
FROM Sales.employees1 e JOIN Sales.departments d
ON e.department_id = d.department_id
WHERE e.salary = (SELECT MAX(salary)
FROM Sales.employees1
WHERE department_id = e.department_id
);



