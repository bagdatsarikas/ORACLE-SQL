


SET SERVEROUTPUT ON;


-- create the emp table to practice 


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
(7369, 'SMITH', 'CLERK', 7902, DATE '1980-12-17', 800, NULL, 20);

INSERT INTO EMP VALUES
(7499, 'ALLEN', 'SALESMAN', 7698, DATE '1981-02-20', 1600, 300, 30);

INSERT INTO EMP VALUES
(7521, 'WARD', 'SALESMAN', 7698, DATE '1981-02-22', 1250, 500, 30);

INSERT INTO EMP VALUES
(7566, 'JONES', 'MANAGER', 7839, DATE '1981-04-02', 2975, NULL, 20);

INSERT INTO EMP VALUES
(7698, 'BLAKE', 'MANAGER', 7839, DATE '1981-05-01', 2850, NULL, 30);

INSERT INTO EMP VALUES
(7788, 'SCOTT', 'ANALYST', 7566, DATE '1987-04-19', 3000, NULL, 20);

INSERT INTO EMP VALUES
(7839, 'KING', 'PRESIDENT', NULL, DATE '1981-11-17', 5000, NULL, 10);

INSERT INTO EMP VALUES
(7902, 'FORD', 'ANALYST', 7566, DATE '1981-12-03', 3000, NULL, 20);

COMMIT;


-- questions

--Create a user-defined RECORD containing an employee's name, salary and job. 
--Retrieve the information of employee number 7788 from the EMP table and display it.



DECLARE
    TYPE T IS RECORD
    (
        N EMP.ENAME%TYPE,
        S EMP.SAL%TYPE,
        J EMP.JOB%TYPE
    );

    X T;
BEGIN
    SELECT ENAME, SAL, JOB INTO X
    FROM EMP
    WHERE EMPNO = 7788;

    DBMS_OUTPUT.PUT_LINE(X.N);
    DBMS_OUTPUT.PUT_LINE(X.S);
    DBMS_OUTPUT.PUT_LINE(X.J);
END;


-- Accept an employee number from the user. Create a RECORD to store and display the 
-- employee's name, salary, job and department number.


DECLARE 
    E EMP.EMPNO%TYPE := &EMPNO;

    TYPE T IS RECORD (
        N EMP.ENAME%TYPE,
        S EMP.SAL%TYPE,
        J EMP.JOB%TYPE,
        D EMP.DEPTNO%TYPE
    );
    X T;
BEGIN 
    SELECT ENAME, SAL, JOB, DEPTNO INTO X 
    FROM EMP 
    WHERE EMPNO = E;

    DBMS_OUTPUT.PUT_LINE(X.N);
    DBMS_OUTPUT.PUT_LINE(X.S);
    DBMS_OUTPUT.PUT_LINE(X.J);
    DBMS_OUTPUT.PUT_LINE(X.D);
END;



-- Create a PL/SQL TABLE to store three salaries: 1500, 2500 and 3500. Display each salary individually.

DECLARE 
    TYPE T IS TABLE OF NUMBER(4)
    INDEX BY BINARY_INTEGER;

    X T;
BEGIN 
    X(0) := 1500;
    X(1) := 2500;
    X(2) := 3500;
    
    DBMS_OUTPUT.PUT_LINE(X(0));
    DBMS_OUTPUT.PUT_LINE(X(1));
    DBMS_OUTPUT.PUT_LINE(X(2));
END;


-- Create a PL/SQL TABLE to store three employee names: SCOTT, KING and SMITH. Display all three names individually.

DECLARE 
    TYPE T IS TABLE OF VARCHAR2(10)
    INDEX BY BINARY_INTEGER;

    X T;
BEGIN 
    X(0) := 'SCOTT';
    X(1) := 'KING';
    X(2) := 'SMITH';

    DBMS_OUTPUT.PUT_LINE(X(0));
    DBMS_OUTPUT.PUT_LINE(X(1));
    DBMS_OUTPUT.PUT_LINE(X(2));
END;


-- Create a PL/SQL TABLE to store employee salaries using employee names as indexes.


DECLARE
    TYPE T IS TABLE OF NUMBER(4)
    INDEX BY VARCHAR2(10);

    X T;
BEGIN
    X('SCOTT') := 3000;
    X('KING') := 5000;
    X('SMITH') := 800;

    DBMS_OUTPUT.PUT_LINE(X('SCOTT'));
    DBMS_OUTPUT.PUT_LINE(X('KING'));
    DBMS_OUTPUT.PUT_LINE(X('SMITH'));
END;


-- Create a PL/SQL TABLE containing five salaries. Display all salaries using a FOR LOOP. Also display the total number of elements.


DECLARE
    TYPE T IS TABLE OF NUMBER(4)
    INDEX BY BINARY_INTEGER;

    X T;
BEGIN
    X(0) := 1000;
    X(1) := 2000;
    X(2) := 3000;
    X(3) := 4000;
    X(4) := 5000;

    FOR I IN 0..(X.COUNT-1) LOOP
        DBMS_OUTPUT.PUT_LINE(X(I));
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Count: ' || X.COUNT);
END;


-- Create a PL/SQL TABLE containing five numbers. Display the total number of elements, 
--delete the element at index 2, and display the new count.

DECLARE
    TYPE T IS TABLE OF NUMBER(4)
    INDEX BY BINARY_INTEGER;

    X T;
BEGIN
    X(0) := 100;
    X(1) := 200;
    X(2) := 300;
    X(3) := 400;
    X(4) := 500;

    DBMS_OUTPUT.PUT_LINE('Before: ' || X.COUNT);

    X.DELETE(2);

    DBMS_OUTPUT.PUT_LINE('After: ' || X.COUNT);
END;


-- 

