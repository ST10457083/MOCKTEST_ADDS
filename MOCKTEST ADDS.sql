--Question 1 Task 1
CREATE TABLE STUDENTS(
student_id(NUMBER)
first_name(VARCHAR(50))
last_name(VARCHAR(50))
age(NUMBER)
marks(NUMBER)
);

--Task 2 
DESC STUDENT;

--Task 3

SELECT * FROM STUDENT;

--QUESTION 2
INSERT INTO STUDENTS VALUES (1, 'John', 'Smith', 20, 75);
INSERT INTO STUDENTS VALUES (2, 'Mary', 'Brown', 22, 45);
INSERT INTO STUDENTS VALUES (3, 'David', 'Lee', 21, 60);
INSERT INTO STUDENTS VALUES (4, 'Sarah', 'Jones', 19, 35);
INSERT INTO STUDENTS VALUES (5, 'Mike', 'Taylor', 23, 80);


--Question 3

SET SERVEROUTPUT ON;

DECLARE
    v_marks NUMBER;
BEGIN
    
    SELECT marks INTO v_marks
    FROM STUDENTS
    WHERE student_id = 2;

    -
    DBMS_OUTPUT.PUT_LINE('Student Marks: ' || v_marks);

  
    IF v_marks >= 50 THEN
        DBMS_OUTPUT.PUT_LINE('Result: PASS');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Result: FAIL');
    END IF;
END;

--Question 4 
CREATE OR REPLACE PROCEDURE check_student_result (
    p_student_id IN NUMBER
)
IS
    v_name  VARCHAR2(50);
    v_marks NUMBER;
BEGIN
    -- Retrieve data
    SELECT first_name, marks
    INTO v_name, v_marks
    FROM STUDENTS
    WHERE student_id = p_student_id;

    -- Check result
    IF v_marks >= 50 THEN
        DBMS_OUTPUT.PUT_LINE(v_name || ' Result: PASS');
    ELSE
        DBMS_OUTPUT.PUT_LINE(v_name || ' Result: FAIL');
    END IF;

END;