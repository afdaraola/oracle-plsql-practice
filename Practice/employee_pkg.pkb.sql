
CREATE OR REPLACE PACKAGE BODY employee_pkg AS

    PROCEDURE display_employee (
        p_employee_id IN NUMBER
    ) AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(
            'Employee ID: ' || p_employee_id
        );
    END display_employee;


    FUNCTION get_employee_status (
        p_employee_id IN NUMBER
    ) RETURN VARCHAR2 AS
    BEGIN
        IF p_employee_id > 0 THEN
            RETURN 'ACTIVE';
        ELSE
            RETURN 'INVALID';
        END IF;
    END get_employee_status;

END employee_pkg;
/
