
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


-- Write an anonymous PL/SQL block that displays the message "Welcome to PL/SQL".

BEGIN 
    DBMS_OUTPUT.PUT_LINE('WELCOME TO pl/sql');
END;



-- Declare a variable to store the employee name SCOTT and display it.

DECLARE
    N VARCHAR2(30) := 'SCOTT';
BEGIN 
    DBMS_OUTPUT.PUT_LINE(N);
END;




-- Declare a numeric variable. Assign the value 3000 inside the BEGIN section and display it.

DECLARE
    S NUMBER;
BEGIN 
    S:= 3000;
    DBMS_OUTPUT.PUT_LINE(S);
END;




-- Store an employee's name, salary and job title in three variables. Display all three values.

DECLARE 
    N VARCHAR(20) := 'SCOTT';
    S NUMBER := 4000;
    J VARCHAR(20) := 'ANALYST';
BEGIN 
    DBMS_OUTPUT.PUT_LINE('name: ' || N);
    DBMS_OUTPUT.PUT_LINE('salary: ' || S);
    DBMS_OUTPUT.PUT_LINE('job: ' || J);
END;




-- Declare two variables with values 100 and 250. Calculate their sum using a third variable.

DECLARE
    A NUMBER := 100;
    B NUMBER := 250;
    T NUMBER;
BEGIN 
    T := A + B;
    DBMS_OUTPUT.PUT_LINE(T);
END;



-- An employee earns 4000 per month. Calculate and display the annual salary.


DECLARE
    S NUMBER := 4000;
    A NUMBER;
BEGIN
    A := S * 12;
    DBMS_OUTPUT.PUT_LINE('Annual Salary: ' || A);
END;


-- An employee earns 3000. Increase the salary by 500 and display the old and new salaries.

SET SERVEROUTPUT ON;

DECLARE 
    S NUMBER := 3000;
BEGIN 
    DBMS_OUTPUT.PUT_LINE('old salary: ' || S);

    S := S + 500;

    DBMS_OUTPUT.PUT_LINE('new salary: ' || S);
END;


-- An employee earns 5000 and receives a 10% salary increase. Calculate the increase amount and new salary.


DECLARE 
    S NUMBER := 5000;
    P NUMBER := 10;
    I NUMBER;
BEGIN
    I := S*P / 100;

    DBMS_OUTPUT.PUT_LINE('increase amount: ' || I);
    DBMS_OUTPUT.PUT_LINE('new salary: ' || (S + I));
END;



-- Accept two numbers from the user, calculate their sum and display the result.

DECLARE 
    A NUMBER := &NUM1;
    B NUMBER := &NUM2;
    T NUMBER;
BEGIN
    T := A + B;

    DBMS_OUTPUT.PUT_LINE('total: ' || T);
END;



-- Accept an employee's name and monthly salary from the user. Calculate and display the annual salary along with the employee's name.

DECLARE
    N VARCHAR2(30) := '&NAME';
    S NUMBER := &SALARY;
    A NUMBER;
BEGIN
    A := S*12

    DBMS_OUTPUT.PUT_LINE('Name: ' || N);
    DBMS_OUTPUT.PUT_LINE('Annual salary: ' || A);
END;



-- 





