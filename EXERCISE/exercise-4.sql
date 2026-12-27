


-- CREATE EMPLOYEES TABLE

CREATE TABLE Employees (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(50)
);

-- CREATE EMPLOYEEUNI TABLE

CREATE TABLE EmployeeUNI (
    id NUMBER,
    unique_id NUMBER,
    CONSTRAINT pk_employeeuni PRIMARY KEY (id, unique_id),
    CONSTRAINT fk_employeeuni FOREIGN KEY (id)
    REFERENCES Employees(id)
);

-- INSERT EMPLOYEES RECORDS

INSERT INTO Employees VALUES (1, 'Alice');
INSERT INTO Employees VALUES (7, 'Bob');
INSERT INTO Employees VALUES (11, 'Meir');
INSERT INTO Employees VALUES (90, 'Winston');
INSERT INTO Employees VALUES (3, 'Jonathan');

-- INSERT EMPLOYEEUNI RECORDS

INSERT INTO EmployeeUNI VALUES (3, 1);
INSERT INTO EmployeeUNI VALUES (11, 2);
INSERT INTO EmployeeUNI VALUES (90, 3);

COMMIT;





-- Write a solution to show the unique ID of each user,
-- If a user does not have a unique ID replace just show null.
-- Return the result table in any order.


SELECT e.unique_id, emp.name
FROM Employees emp
LEFT OUTER JOIN EmployeeUNI e
ON emp.id = e.id;




-- Find employees whose names contain the letter 'o'
-- and have more than 5 characters.
-- Return id, employee_name in uppercase and name_length.
-- Sort by name_length in descending order.


SELECT id,
        UPPER(name),
        LENGTH(name) as name_length
FROM employees 
WHERE name like '%o%' AND 
LENGTH(name) > 5
ORDER BY name_length DESC;




-- Display all employees along with their unique IDs.
-- If an employee has a unique ID, display 'Assigned'.
-- Otherwise, display 'Not Assigned'.
-- Return id, name, unique_id and status.
-- Order the result by employee ID.



SELECT emp.id, 
       emp.name,
       e.unique_id,
       CASE 
        WHEN e.unique_id IS NULL THEN 'ASSIGNED'
        ELSE 'NOT ASSIGNED' 
       END AS status
FROM Employees emp
LEFT OUTER JOIN EmployeeUNI e
ON emp.id = e.id
ORDER BY e.id;


SELECT e.id,
       e.name,
       u.unique_id,
       NVL2(U.unique_id, 'ASSIGNED', 'NOT ASSIGNED')
FROM Employees emp
LEFT OUTER JOIN EmployeeUNI e
ON emp.id = e.id
ORDER BY e.id;



-- Find employees who have not been assigned a unique ID.
-- Return employee ID and name.
-- Solve using a subquery without JOIN.
-- Order the result by employee ID.


SELECT id,
       name
FROM employees 
WHERE id NOT IN (
    SELECT id FROM employeeuni
) 
ORDER BY id;




-- Find employees who have been assigned at least one unique ID.
-- Return employee ID and name.
-- Solve using EXISTS without JOIN.
-- Order the result by employee ID.

SELECT e.id, 
       e.name
FROM employees e 
WHERE EXISTS(
    SELECT 1 
    FROM employeeuni u 
    WHERE u.id = e.id
)
ORDER BY e.id;



SELECT e.id, e.name
FROM Employees e
WHERE (
    SELECT COUNT(*)
    FROM EmployeeUNI u
    WHERE u.id = e.id
) > 0;


-- Find employees who have never been assigned a unique ID.
-- Return employee ID and name.
-- Solve using NOT EXISTS without JOIN.
-- Order the result by employee ID.


SELECT e.id,
       e.name
FROM Employees e
WHERE NOT EXISTS (
    SELECT 1
    FROM EmployeeUNI u
    WHERE u.id = e.id
)
ORDER BY e.id;



-- Calculate the total number of employees,
-- employees with assigned unique IDs and
-- employees without assigned unique IDs.
-- Count each employee only once.
-- Return all three counts in a single row.


SELECT COUNT(DISTINCT e.id) AS total_employees,
        COUNT(DISTINCT CASE 
                WHEN u.unique_id IS NOT NULL THEN e.id
                END) AS assigned_id,
        COUNT(DISTINCT CASE 
                WHEN u.unique_id IS NULL THEN e.ID
                END) AS unassigned_id
FROM employees e 
LEFT OUTER JOIN employeeuni u 
ON e.id = u.id;



-- Calculate the percentage of employees who have
-- been assigned a unique ID and those who have not.
-- Count each employee only once.
-- Round both percentages to 2 decimal places.
-- Prevent division by zero.


SELECT 
    ROUND(COUNT(DISTINCT CASE 
            WHEN u.unique_id IS NOT NULL THEN e.id 
            END) * 100
            / NULLIF(COUNT(DISTINCT e.id),0),2
        ) AS assigned_percentage,

    ROUND(COUNT (DISTINCT CASE
            WHEN u.unique_id IS NULL THEN e.id
            END) * 100 
            / NULLIF(COUNT(DISTINCT e.id),0),2
        ) AS unassigned_percentage
FROM employees e 
LEFT OUTER JOIN employeeuni u 
ON e.id = u.id;
