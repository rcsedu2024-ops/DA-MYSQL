-- LIKE Operator Practice Questions
CREATE TABLE Emp (
id INT,
name VARCHAR(100),
dept VARCHAR(20),
salary INT
);
INSERT INTO Emp VALUES
(1, 'Rahul', 'IT', 50000),
(2, 'Ramesh', 'HR', 35000),
(3, 'Karan', 'Finance', 45000),
(4, 'Mahesh', 'Marketing', 40000),
(5, 'Suresh', 'IT', 55000),
(6, 'Arjun', 'Sales', 38000),
(7, 'Manish', 'Admin', 42000),
(8, 'Ganesh', 'Finance', 47000),
(9, 'Naresh', 'HR', 39000),
(10, 'Rohan', 'IT', 52000),
(11, 'Mohan', 'Sales', 41000),
(12, 'Kishan', 'Marketing', 43000),
(13, 'Dinesh', 'Admin', 46000),
(14, 'Rajesh', 'Finance', 51000),
(15, 'Kiran', 'IT', 48000);
-- SELECT Queries
-- Q6. Display employees whose names have 'a' as the second character.
SELECT * FROM EMP WHERE NAME LIKE '_A%';
-- Q7. Display employees whose names contain 'es'.
SELECT * FROM EMP WHERE NAME LIKE '%ES%';
-- Q8. Display employees whose names end with 'n'
SELECT * FROM EMP WHERE NAME LIKE '%N';
-- Q9. Display employees whose names start with 'M' and contain 'e'
SELECT * FROM EMP WHERE NAME LIKE 'M%'AND NAME LIKE '%E%';
-- Q10. Display employees whose names have exactly 6 characters and end with 'h'.
SELECT * FROM EMP WHERE NAME LIKE'______' AND NAME LIKE '%H';
-- Q11. Display employees whose names start with 'A'.
SELECT * FROM EMP WHERE NAME LIKE 'A%';
-- Q12. Display employees whose names end with 'an'.
SELECT * FROM EMP WHERE NAME LIKE '%AN';
-- Q13. Display employees whose names contain 'oh'.
SELECT * FROM EMP WHERE NAME LIKE '%OH%';
-- Q14. Display employees whose names have exactly 7 characters.
SELECT * FROM EMP WHERE NAME LIKE '_______';
-- Q15. Display employees whose names start with 'S'.
SELECT * FROM EMP WHERE NAME LIKE 'S%';
-- Update Queries

-- Q6. Increase salary by 1500 for employees whose names have 'a' as the second character.
UPDATE EMP SET SALARY=SALARY+1500 WHERE NAME LIKE '_A%';
-- Q7. Increase salary by 4000 for employees whose names contain 'es'.
UPDATE EMP SET SALARY=SALARY+4000 WHERE NAME LIKE '%ES%';
-- Q8. Increase salary by 1000 for employees whose names end with 'n'.
UPDATE EMP SET SALARY=SALARY+1000 WHERE NAME LIKE '%N';
-- Q9. Increase salary by 5000 for employees whose names start with 'M' and contain 'e'.
UPDATE EMP SET SALARY=SALARY+5000 WHERE NAME LIKE 'M%' AND NAME LIKE '%E%';
-- Q10. Increase salary by 2000 for employees whose names have exactly 6 characters and end with 'h'.
UPDATE EMP SET SALARY=SALARY+2000 WHERE NAME LIKE '______' AND NAME LIKE '%H';
-- Delete Queries
-- Q6. Delete employees whose names have 'a' as the second character.
DELETE FROM EMP WHERE NAME LIKE '_A%';
-- Q7. Delete employees whose names contain 'es'.
DELETE FROM EMP WHERE NAME LIKE '%ES%';
-- Q8. Delete employees whose names end with 'n'.
DELETE FROM EMP WHERE NAME LIKE '%N';
-- Q9. Delete employees whose names start with 'M' and contain 'e'.
DELETE FROM EMP WHERE NAME LIKE 'M%' AND NAME LIKE '%E%';
-- Q10. Delete employees whose names have exactly 6 characters and end with 'h'.
DELETE FROM EMP WHERE NAME LIKE '______' AND NAME LIKE '%H';
-- Case Operator

CREATE TABLE employees (
 emp_id INT PRIMARY KEY,
 emp_name VARCHAR(50),
 department VARCHAR(30),
 salary DECIMAL(10,2),
 experience INT,
 age INT
);
INSERT INTO employees VALUES
(101,'Ravi','IT',65000,5,28),
(102,'Priya','HR',45000,2,24),
(103,'Amit','Finance',75000,8,35),
(104,'Sneha','IT',55000,3,27),
(105,'Rahul','Sales',40000,1,22),
(106,'Kiran','Finance',90000,12,40),
(107,'Anjali','HR',52000,4,29),
(108,'Suresh','Sales',68000,7,33);
-- Case Operator Queries

-- Example 3: Department Bonus
-- **Q3.** Display the employee name, department, salary, and bonus amount based on the department. Calculate the bonus as follows:
-- IT employees receive a 20% bonus.
-- Finance employees receive a 15% bonus.
-- HR employees receive a 10% bonus.
-- Employees from other departments receive a 5% bonus.
-- Example 4: Voting Eligibility
SELECT emp_name,department,salary,
CASE
WHEN department='IT' THEN salary*0.20
WHEN department='Finance' THEN salary*0.15
WHEN department='HR' THEN salary*0.10
ELSE salary*0.05
END AS bonus_amount
FROM employees;
-- **Q4.** Display the employee name, age, and voting eligibility status. If an employee's age is 18 or above, display 'Eligible'; otherwise, display 'Not Eligible'.
-- Example 5: Grade Employees
SELECT emp_name,age,
CASE
WHEN age>=18 THEN 'Eligible'
ELSE 'Not Eligible'
END AS voting_status
FROM employees;
-- **Q5.** Display the employee name, salary, and grade based on salary:
-- Salary greater than or equal to 80,000: Grade A.
-- Salary greater than or equal to 60,000: Grade B.
-- Salary greater than or equal to 50,000: Grade C.
-- Salary below 50,000: Grade D.
SELECT emp_name,salary,
CASE
WHEN salary>=80000 THEN 'Grade A'
WHEN salary>=60000 THEN 'Grade B'
WHEN salary>=50000 THEN 'Grade C'
ELSE 'Grade D'
END AS grade
FROM employees;
-- Example 6: CASE in ORDER BY
-- **Q6.** Display all employees, showing employees from the IT department first, followed by employees from all other departments, using the CASE operator in the ORDER BY clause.
SELECT *
FROM employees
ORDER BY
CASE
WHEN department='IT' THEN 1
ELSE 2
END;
-- Example 7: CASE in UPDATE
-- **Q7.** Increase employee salaries based on their years of experience:
-- Employees with 10 or more years of experience receive a salary increase of 10,000.
-- Employees with 5 or more years of experience but less than 10 years receive a salary increase of 5,000.
-- Employees with less than 5 years of experience receive a salary increase of 2,000.
UPDATE employees
SET salary=salary+
CASE
WHEN experience>=10 THEN 10000
WHEN experience>=5 THEN 5000
ELSE 2000
END;
-- Example 8: CASE with Aggregate Function
-- **Q8.** Calculate and display the total salary of employees working in the IT department using the CASE operator and the

SELECT SUM(
CASE
WHEN department='IT' THEN salary
ELSE 0
END
) AS total_IT_salary
FROM employees;