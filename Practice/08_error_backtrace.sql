/*
FORMAT_ERROR_STACK shows the error messages.
FORMAT_ERROR_BACKTRACE identifies where the error originated, even when it was raised in a nested procedure.
RAISE preserves and propagates the original exception.
*/

SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE test_inner_error AS
BEGIN
    RAISE_APPLICATION_ERROR(
        -20001,
        'Simulated business error'
    );
END;
/

CREATE OR REPLACE PROCEDURE test_outer_error AS
BEGIN
    test_inner_error;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR STACK:');
        DBMS_OUTPUT.PUT_LINE(
            DBMS_UTILITY.FORMAT_ERROR_STACK
        );

        DBMS_OUTPUT.PUT_LINE('ERROR BACKTRACE:');
        DBMS_OUTPUT.PUT_LINE(
            DBMS_UTILITY.FORMAT_ERROR_BACKTRACE
        );

        RAISE;
END;
/

BEGIN
    test_outer_error;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Final error: ' || SQLERRM);
END;
/