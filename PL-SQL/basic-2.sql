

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


-- Declare a number with a value of 20. If the number is greater than 10, display "Greater than 10".

DECLARE 
    N NUMBER := 20;
BEGIN
    IF N > 10 THEN 
        DBMS_OUTPUT.PUT_LINE('Greater than 10');
    END IF;
END;


-- Accept a salary from the user. If the salary is greater than 3000, display "High Salary".

DECLARE 
    S NUMBER := &SALARY;
BEGIN 
    IF S > 3000 THEN 
        DBMS_OUTPUT.PUT_LINE('high salary');
    END IF;
END;


-- Accept a number from the user. If the number is greater than or equal to 100, display "High". Otherwise, display "Low".

DECLARE 
    N NUMBER := &NUM;
BEGIN
    IF N > 100 THEN 
        DBMS_OUTOUT.PUT_LINE('HIGH');
    ELSE 
        DBMS_OUTPUT.PUT_LINE('Low');
    END IF;
END;


-- Accept a number from the user. Determine whether the number is positive, negative or zero.

DECLARE 
    N NUMBER := &NUM;
BEGIN 
    IF N > O THEN
        DBMS_OUTPUT.PUT_LINE('Positive');
    ELSIF N < 0 THEN 
        DBMS_OUTPUT.PUT_LINE('Negative');
    ELSE 
        DBMS_OUTPUT.PUT_LINE('zero');
    END IF;
END;



-- Accept a number from the user. Display "Monday" for 1, "Tuesday" for 2 and "Invalid" for any other number.

DECLARE 
    N NUMBER := &NUM;
BEGIN 
    CASE N 
        WHEN 1 THEN 
            DBMS_OUTPUT.PUT_LINE('Monday');
        WHEN 2 THEN 
            DBMS_OUTPUT.PUT_LINE('Tuesday');
        ELSE 
            DBMS_OUTPUT.PUT_LINE('Invalid');
    END CASE;
END;


-- Accept a department number and display its department name.

DECLARE 
    D NUMBER := &DEPTNO;
BEGIN 
    CASE D 
        WHEN 10 THEN 
            DBMS_OUTPUT.PUT_LINE('ACCOUNTING');
        WHEN 20 THEN 
            DBMS_OUTPUT.PUT_LINE('RESEARCH');
        WHEN 30 THEN 
            DBMS_OUTPUT.PUT_LINE('RESEARCH');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Unknown');
    END CASE;
END;


-- Accept an age from the user. If the age is 18 or above, display "Adult". Otherwise, display "Minor".

DECLARE 
    A NUMBER := &AGE;
BEGIN 
    CASE 
        WHEN A >= 18 THEN 
            DBMS_OUTPUT.PUT_LINE('Adult');
        ELSE 
            DBMS_OUTPUT.PUT_LINE('Minor');
    END CASE;
END;


-- Accept an exam score. Display "Excellent" if the score is 90 or above, 
-- "Passed" if it is 60 or above, and "Failed" otherwise.

DECLARE 
     S NUMBER := &SCORE;
BEGIN 
    CASE 
        WHEN S >= 90 THEN 
            DBMS_OUTPUT.PUT_LINE('Excellent');
        WHEN S >=60 THEN 
            DBMS_OUTPUT.PUT_LINE('Passed');
        ELSE 
            DBMS_OUTPUT.PUT_LINE('Failed');
    END CASE;
END;






-- print numbers from 1 to 5 using a FOR LOOP.

BEGIN 
    FOR I IN 1..5 LOOP
        DBMS_OUTPUT.PUT_LINE(I);
    END LOOP;
END;


-- Display the message "Welcome to Oracle" three times using a FOR LOOP.

BEGIN 
    FOR I IN 1..3 LOOP
        DBMS_OUTPUT.PUT_LINE('Welcome to Oracle');
    END LOOP;
END;



-- Accept a number from the user and print all numbers from 1 to the entered number.

DECLARE
    N NUMBER := &NUM;
BEGIN 
    FOR I IN 1..N LOOP
        DBMS_OUTPUT.PUT_LINE(I);
    END LOOP;
END;


-- Print numbers from 5 to 1 using a REVERSE FOR LOOP.

BEGIN 
    FOR IN IN REVERSE 1..5 LOOP
        DBMS_OUTPUT.PUT_LINE(I);
    END LOOP;
END;


-- Accept a positive integer from the user. Print a countdown from that number to 1. 
-- After the loop finishes, display "Finished".

DECLARE 
    N NUMBER := &NUM;
BEGIN 
    FOR I IN REVERSE 1..N LOOP 
        DBMS_OUTPUT.PUT_LINE(I);
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Finished');
END;


-- 
