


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


SET SERVEROUTPUT ON;



--Retrieve and display the name, salary and job of all employees without declaring a separate cursor.

BEGIN 
    FOR I IN (SELECT * FROM EMP ORDER BY EMPNO) LOOP
        DBMS_OUTPUT.PUT_LINE(
            I.ENAME || ' ' || I.SAL || ' ' || I.JOB
        );

    END LOOP;
END;


-- etrieve the name of employee number 9999. If the employee does not exist, display a friendly error message.

DECLARE 
    N EMP.ENAME%TYPE;
BEGIN 
    SELECT ENAME INTO N 
    FROM EMP 
    WHERE EMPNO = 9999;

    DBMS_OUTPUT.PUT_LINE(N);

EXCEPTION
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('Employee not found');
END;



-- Retrieve an employee's name from department 20 using SELECT INTO. Handle the exception if the query returns multiple rows.

DECLARE 
    N EMP.ENAME%TYPE;
BEGIN 
    SELECT ENAME INTO N 
    FROM EMP 
    WHERE DEPTNO = 20;

    DBMS_OUTPUT.PUT_LINE(N);

EXCEPTION 
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('TOO MANY ROWS FOUND');
END;



-- Retrieve an employee's name using the department number entered by the user. Handle all three possible exception cases.

DECLARE 
    N EMP.ENAME%TYPE;
    D EMP.DEPTNO%TYPE := &DEPTNO;

BEGIN 
    SELECT ENAME INTO N 
    FROM EMP
    WHERE DEPTNO = D;

    DBMS_OUTPUT.PUT_LINE(N);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No employee found');
    WHEN TOO_MANY_ROWS THEN 
        DBMS_OUTPUT.PUT_LINE('Multiple employees found');
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE('Unexpected error occurred');
END;



-- Retrieve an employee's name from department 20. If an exception occurs, display the actual Oracle error code and error message.

DECLARE 
    N EMP.ENAME%TYPE;
BEGIN 
    SELECT ENAME INTO N 
    FROM EMP 
    WHERE DEPTNO = 20;

    DBMS_OUTPUT.PUT_LINE(N);
EXCEPTION 
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE(SQLCODE);
        DBMS_OUTPUT.PUT_LINE(SQLERRM);

END;



-- Retrieve KING's salary. If his salary is greater than 3000, generate a custom error message stating that the salary exceeds the allowed limit.

DECLARE 
    S EMP.SAL%TYPE;
BEGIN 
    SELECT SAL INTO S 
    FROM EMP 
    WHERE ENAME = 'KING';
    
    IF S > 3000 THEN 
        RAISE_APPLICATION_ERROR(-20001, 'Salary exceeds 3000');

    END IF;

    DBMS_OUTPUT.PUT_LINE(S);

EXCEPTION
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE(SQLCODE);
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;



 -- Retrieve KING's salary. If his salary exceeds 3000, generate a custom exception, display the error message and re-raise the exception.

 DECLARE
    S EMP.SAL%TYPE;
BEGIN 
    SELECT SAL INTO S
    FROM EMP
    WHERE ENAME = 'KING';

    IF S > 3000 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Salary exceeds 3000');
    END IF;

    DBMS_OUTPUT.PUT_LINE(S);
EXCEPTION 
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE(SQLERRM);

        RAISE;

END;

