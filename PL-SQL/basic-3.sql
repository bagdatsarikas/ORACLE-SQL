



SET SERVEROUTPUT ON;


-- Retrieve the employee name of employee number 7788 from the EMP table. 
-- Store it in a variable and display it.

DECLARE
    N VARCHAR2(20);
BEGIN
    SELECT ENAME INTO N
    FROM EMP
    WHERE EMPNO = 7788;

    DBMS_OUTPUT.PUT_LINE(N);
END;



-- Retrieve the salary of employee number 7788 from the EMP table. 
-- Store it in a variable and display it.

DECLARE
    S NUMBER;
BEGIN
    SELECT SAL INTO S
    FROM EMP
    WHERE EMPNO = 7788;

    DBMS_OUTPUT.PUT_LINE('Salary: ' || S);
END;




-- Retrieve the job of employee number 7839 from the EMP table. 
-- Store it in a variable and display the result.

DECLARE
    J VARCHAR2(20);
BEGIN
    SELECT JOB INTO J
    FROM EMP
    WHERE EMPNO = 7839;

    DBMS_OUTPUT.PUT_LINE('Salary: ' || J);
END;




-- Accept an employee number from the user. 
-- Retrieve the employee's name, salary and job from the EMP table and display the results.


DECLARE 
    E NUMBER := &EMPNO;
    N VARCHAR2(30);
    S NUMBER;
    J VARCHAR2(20);
BEGIN 
    SELECT ENAME, SAL, JOB INTO N, S, J 
    FROM EMP
    WHERE EMPNO = E;

    DBMS_OUTPUT.PUT_LINE('Name: ' || N);
    DBMS_OUTPUT.PUT_LINE('Salary: ' || S);
    DBMS_OUTPUT.PUT_LINE('Job: ' || J);
END;



-- Declare a variable using the data type of the ENAME column in the EMP table. Retrieve and display the name of employee number 7788.

DECLARE 
    N EMP.ENAME%TYPE;
BEGIN 
    SELECT ENAME INTO N 
    FROM EMP 
    WHERE EMPNO = 7788;

    DBMS_OUTPUT.PUT_LINE(N);
END;



-- Declare a variable using the data type of the SAL column in the EMP table. Retrieve and display the salary of employee number 7788.

DECLARE 
    S EMP.SAL%TYPE;
BEGIN 
    SELECT SAL INTO S 
    FROM EMP 
    WHERE EMPNO = 7788;

    DBMS_OUTPUT.PUT_LINE('salary: ' || S);
END;


-- Retrieve the employee name, salary and job of employee number 7788 from the EMP table. 
-- Declare all three variables using the %TYPE attribute and display their values.

DECLARE
    N EMP.ENAME%TYPE;
    S EMP.SAL%TYPE;
    J EMP.JOB%TYPE;
BEGIN
    SELECT ENAME, SAL, JOB INTO N, S, J
    FROM EMP
    WHERE EMPNO = 7788;

    DBMS_OUTPUT.PUT_LINE('Name: ' || N);
    DBMS_OUTPUT.PUT_LINE('Salary: ' || S);
    DBMS_OUTPUT.PUT_LINE('Job: ' || J);
END;



-- Retrieve the entire row of employee number 7788 from the EMP table

DECLARE
    R EMP%ROWTYPE;
BEGIN
    SELECT * INTO R
    FROM EMP
    WHERE EMPNO = 7788;

    DBMS_OUTPUT.PUT_LINE(R.ENAME);
END;


-- Retrieve the entire row of employee number 7839 from the EMP table using %ROWTYPE. Display only the employee's salary.


DECLARE 
    R EMP%ROWTYPE;
BEGIN 
    SELECT * INTO R 
    FROM EMP 
    WHERE EMPNO = 7839;

    DBMS_OUTPUT.PUT_LINE('SALARY: ' || R.SAL);

END;



-- Retrieve the entire row of employee number 7839 from the EMP table using %ROWTYPE. Display only the employee's JOB.

DECLARE 
    R EMP%ROWTYPE;
BEGIN 
    SELECT * INTO R 
    FROM EMP
    WHERE EMPNO = 7839;

        DBMS_OUTPUT.PUT_LINE('Salary: ' || R.JOB);

END;



--Retrieve the entire row of employee number 7788 from the EMP table using %ROWTYPE. 
-- Display the employee's name, salary, job and department number.


DECLARE 
    R EMP%ROWTYPE;
BEGIN 
    SELECT * INTO R 
    FROM EMP
    WHERE EMPNO = 7788;

    DBMS_OUTPUT.PUT_LINE('Name: ' || R.ENAME);
    DBMS_OUTPUT.PUT_LINE('Name: ' || R.SAL);
    DBMS_OUTPUT.PUT_LINE('Name: ' || R.JOB);
    DBMS_OUTPUT.PUT_LINE('Name: ' || R.DEPTNO);

END;


-- Create a RECORD containing an employee's name, salary and job. Retrieve the information of employee number 7788 from the EMP table and display it.


DECLARE
    TYPE P IS RECORD
    (
        N EMP.ENAME%TYPE,
        S EMP.SAL%TYPE,
        J EMP.JOB%TYPE
    );

    R P;
BEGIN
    SELECT ENAME, SAL, JOB INTO R
    FROM EMP
    WHERE EMPNO = 7788;

    DBMS_OUTPUT.PUT_LINE(R.N);
    DBMS_OUTPUT.PUT_LINE(R.S);
    DBMS_OUTPUT.PUT_LINE(R.J);
END;


-- reate a PL/SQL TABLE that stores three numbers: 10, 20 and 30. Display each number individually.

DECLARE
    TYPE T IS TABLE OF NUMBER
    INDEX BY BINARY_INTEGER;

    K T;
BEGIN
    K(0) := 10;
    K(1) := 20;
    K(2) := 30;

    DBMS_OUTPUT.PUT_LINE(K(0));
    DBMS_OUTPUT.PUT_LINE(K(1));
    DBMS_OUTPUT.PUT_LINE(K(2));
END;



-- Create a PL/SQL TABLE that stores three employee names: SCOTT, KING and SMITH. Display each name individually.

DECLARE
    TYPE T IS TABLE OF VARCHAR2(20)
    INDEX BY BINARY_INTEGER;

    K T;
BEGIN
    K(0) := 'SCOTT';
    K(1) := 'KING';
    K(2) := 'SMITH';

    DBMS_OUTPUT.PUT_LINE(K(0));
    DBMS_OUTPUT.PUT_LINE(K(1));
    DBMS_OUTPUT.PUT_LINE(K(2));
END;
