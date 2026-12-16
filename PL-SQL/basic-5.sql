

CREATE TABLE EMP
(
    EMPNO    NUMBER(4) PRIMARY KEY,
    ENAME    VARCHAR2(10),
    JOB      VARCHAR2(9),
    MGR      NUMBER(4),
    HIREDATE DATE,
    SAL      NUMBER(7,2),
    COMM     NUMBER(7,2),
    DEPTNO   NUMBER(2)
);

INSERT INTO EMP VALUES
(7369, 'SMITH', 'CLERK', 7902,
 DATE '1980-12-17', 800, NULL, 20);

INSERT INTO EMP VALUES
(7499, 'ALLEN', 'SALESMAN', 7698,
 DATE '1981-02-20', 1600, 300, 30);

INSERT INTO EMP VALUES
(7521, 'WARD', 'SALESMAN', 7698,
 DATE '1981-02-22', 1250, 500, 30);

INSERT INTO EMP VALUES
(7566, 'JONES', 'MANAGER', 7839,
 DATE '1981-04-02', 2975, NULL, 20);

INSERT INTO EMP VALUES
(7698, 'BLAKE', 'MANAGER', 7839,
 DATE '1981-05-01', 2850, NULL, 30);

INSERT INTO EMP VALUES
(7788, 'SCOTT', 'ANALYST', 7566,
 DATE '1987-04-19', 3000, NULL, 20);

INSERT INTO EMP VALUES
(7839, 'KING', 'PRESIDENT', NULL,
 DATE '1981-11-17', 5000, NULL, 10);

INSERT INTO EMP VALUES
(7902, 'FORD', 'ANALYST', 7566,
 DATE '1981-12-03', 3000, NULL, 20);

COMMIT;





SET SERVEROUTPUT ON;

-- Create a RECORD containing an employee's name and salary. 
-- Create a PL/SQL TABLE of that record type. Store the information of two employees manually and display their details.


DECLARE 
    TYPE R IS RECORD 
    (
        N VARCHAR2(10),
        S NUMBER
    );

    TYPE T IS TABLE OF R 
    INDEX BY BINARY_INTEGER;

    X T;

BEGIN 
    X(0).N := 'SCOTT';
    X(0).S := 3000;
    X(1).N := 'KING';
    X(1).S := 400;

    DBMS_OUTPUT.PUT_LINE(X(0).N || ' ' || X(0).S);
    DBMS_OUTPUT.PUT_LINE(X(1).N || ' ' || X(1).S);
END;


-- Create a table of records containing employee name, salary and job using %TYPE. 
-- Retrieve the information of employees with EMPNO 7788 and 7369 from the EMP table and display their details.


DECLARE
    -- Step 1: Define the record structure
    TYPE R IS RECORD
    (
        N EMP.ENAME%TYPE,
        S EMP.SAL%TYPE,
        J EMP.JOB%TYPE
    );

    -- Step 2: Define a table of records
    TYPE T IS TABLE OF R
    INDEX BY BINARY_INTEGER;

    X T;

BEGIN
    SELECT ENAME, SAL, JOB INTO X(0)
    FROM EMP
    WHERE EMPNO = 7788;

    SELECT ENAME, SAL, JOB INTO X(1)
    FROM EMP
    WHERE EMPNO = 7369;

    DBMS_OUTPUT.PUT_LINE(X(0).N || ' ' || X(0).S || ' ' || X(0).J);
    DBMS_OUTPUT.PUT_LINE(X(1).N || ' ' || X(1).S || ' ' || X(1).J);
END;


-- Retrieve the name, salary and job of three employees into a table of records. 
-- Display all records using a FOR LOOP and print the total number of records.

   
DECLARE
    TYPE R IS RECORD
    (
        N EMP.ENAME%TYPE,
        S EMP.SAL%TYPE,
        J EMP.JOB%TYPE
    );

    TYPE T IS TABLE OF R
    INDEX BY BINARY_INTEGER;

    X T;

BEGIN
    SELECT ENAME, SAL, JOB INTO X(0)
    FROM EMP WHERE EMPNO = 7788;

    SELECT ENAME, SAL, JOB INTO X(1)
    FROM EMP WHERE EMPNO = 7839;

    SELECT ENAME, SAL, JOB INTO X(2)
    FROM EMP WHERE EMPNO = 7369;

    FOR I IN 0..(X.COUNT-1) LOOP
        DBMS_OUTPUT.PUT_LINE(
            X(I).N || ' ' || X(I).S || ' ' || X(I).J
        );
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Total Records: ' || X.COUNT);
END;


-- IMPLICIT CURSOR %ROWCOUNT 

-- Retrieve the name of employee 7788. Display the employee name and the number of rows retrieved using SQL%ROWCOUNT.

DECLARE
    N EMP.ENAME%TYPE;
BEGIN 
    SELECT ENAME INTO N 
    FROM EMP
    WHERE EMPNO = 7788;

    DBMS_OUTPUT.PUT_LINE(N);
    DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT);
END;



-- ncrease the salary of all employees in department 20 by 500. Display the number of updated rows using SQL%ROWCOUNT.

BEGIN 
    SAVEPOINT SP1;

    UPDATE EMP
    SET SAL = SAL + 500 
    WHERE DEPTNO = 20;

    DBMS_OUTPUT.PUT_LINE('UPDATED ROW: ' || SQL%ROWCOUNT);

    ROLLBACK TO SP1;
END;



-- Declare an explicit cursor to retrieve employee names from the EMP table. Fetch and display only the first employee's name.

DECLARE 
    CURSOR C1 IS SELECT ENAME FROM EMP 
    ORDER BY EMPNO;

    N EMP.ENAME%TYPE;
BEGIN 
    OPEN C1;

    FETCH C1 INTO N;

    DBMS_OUTPUT.PUT_LINE(N);

    CLOSE C1;
END;



-- 

DECLARE 
    CURSOR C1 IS SELECT ENAME FROM EMP
    ORDER BY EMPNO;

    N EMP.ENAME%TYPE;

BEGIN 
    OPEN C1;
    FETCH C1 INTO N; 
    DBMS_OUTPUT.PUT_LINE(N);

    FETCH C1 INTO N; 
    DBMS_OUTPUT.PUT_LINE(N);
    CLOSE C1;
END;



-- Retrieve and display the name, salary and job of all employees using an explicit cursor, %ROWTYPE and a LOOP.


DECLARE
    CURSOR C1 IS SELECT * FROM EMP
    ORDER BY EMPNO;

    X EMP%ROWTYPE;

BEGIN
    OPEN C1;

    LOOP
        FETCH C1 INTO X;

        EXIT WHEN C1%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
            X.ENAME || ' ' || X.SAL || ' ' || X.JOB
        );

    END LOOP;

    CLOSE C1;
END;



-- Retrieve the name and salary of all employees using an explicit cursor. Display each employee with a sequential row number using C1%ROWCOUNT.

DECLARE
    CURSOR C1 IS SELECT * FROM EMP
    ORDER BY EMPNO;

    X EMP%ROWTYPE;

BEGIN
    OPEN C1;

    LOOP
        FETCH C1 INTO X;

        EXIT WHEN C1%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
            C1%ROWCOUNT || ' ' || X.ENAME || ' ' || X.SAL
        );

    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Total Employees: ' || C1%ROWCOUNT);

    CLOSE C1;
END;


-- 



