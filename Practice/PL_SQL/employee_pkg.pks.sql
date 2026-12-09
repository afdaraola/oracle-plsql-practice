
CREATE OR REPLACE PACKAGE employee_pkg AS

    PROCEDURE display_employee (
        p_employee_id IN NUMBER
    );

    FUNCTION get_employee_status (
        p_employee_id IN NUMBER
    ) RETURN VARCHAR2;

END employee_pkg;
/
