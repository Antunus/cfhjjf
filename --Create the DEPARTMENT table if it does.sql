--Create the DEPARTMENT table if it does not exist
CREATE TABLE IF NOT EXISTS DEPARTMENT (
    EMPLOYEE_ID TEXT,
    NAME TEXT,
    DEPARTMENT_ID TEXT,
    MANGER_ID TEXT,
    SALARY REAL
);
--Insert sample data into the DEPARTMENT table
INSERT INTO DEPARTMENT (EMPLOYEE_ID, NAME, DEPARTMENT_ID, MANGER_ID, SALARY) VALUES
('100', 'John Doe', '90', '100', 24000),
('101', 'Jane Smith', '90', '100', 22000),
('102', 'Emily Davis', '90', '100', 21000),
('103', 'Michael Brown', '90', '100', 23000),
('104', 'Sarah Wilson', '90', '100', 25000),
('105', 'David Lee', '90', '100', 24000),
('1973', 'Alice Johnson', '90', '100', 26000),
('106', 'Chris Miller', '90', '100', 22000);

--Query to count the number of employees in each department
SELECT department_id AS "Department Code",
         COUNT(*) AS "Number of Employees"

FROM DEPARTMENT
GROUP BY department_id;

--Query to sum the salary of each department
SELECT department_id, SUM(salary) 
FROM DEPARTMENT
GROUP BY department_id;

--Query to count the number of employees and sum the salary of each department
SELECT department_id AS "Department Code", 
COUNT(*) AS "Number of Employees",
SUM(salary) AS "Total Salary"
FROM DEPARTMENT
WHERE MANGER_ID = '103'
GROUP BY department_id;

--Query to sum the salary of emploee with a specific manager
SELECT DEPARTMENT_ID AS "Department Code",
SUM(SALARY) AS "Total Salary"
FROM DEPARTMENT
WHERE MANGER_ID = '103'
GROUP BY DEPARTMENT_ID;

--Query to find Department with more than 2  employees
SELECT DEPARTMENT_ID, COUNT(*) AS "Number of Employees"
FROM DEPARTMENT
GROUP BY DEPARTMENT_ID
HAVING COUNT(*) > 2;

    