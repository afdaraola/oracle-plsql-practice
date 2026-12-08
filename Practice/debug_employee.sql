SET SERVEROUTPUT ON;

DECLARE
    v_employee_id NUMBER := 1001;
    v_status      VARCHAR2(20);
BEGIN
    employee_pkg.display_employee(v_employee_id);

    v_status := employee_pkg.get_employee_status(v_employee_id);

    DBMS_OUTPUT.PUT_LINE('Status: ' || v_status);
END;
/