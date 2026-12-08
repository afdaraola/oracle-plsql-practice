SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE hello_world AS
BEGIN
    DBMS_OUTPUT.PUT_LINE('Hello from my Oracle PL/SQL development environment!');
END;
/

BEGIN
    hello_world;
END;
/