

/*
What this test does:
1. Simulates a loan posting failure (ORA-20050).
2. Captures the Oracle error details.
3. Calls your reusable logging package.
4. Commits the error record independently.
5. Rolls back the caller's transaction.
The key is that the log should remain available despite the rollback.
*/

SET SERVEROUTPUT ON;

BEGIN
    -- Simulate an application error
    BEGIN
        RAISE_APPLICATION_ERROR(
            -20050,
            'Simulated loan posting failure'
        );

    EXCEPTION
        WHEN OTHERS THEN
            error_log_pkg.log_error(
                p_error_code      => SQLCODE,
                p_error_message   => SQLERRM,
                p_error_stack     => DBMS_UTILITY.FORMAT_ERROR_STACK,
                p_error_backtrace => DBMS_UTILITY.FORMAT_ERROR_BACKTRACE,
                p_call_stack      => DBMS_UTILITY.FORMAT_CALL_STACK
            );

            DBMS_OUTPUT.PUT_LINE('Error successfully logged.');
            ROLLBACK;
    END;
END;
/






SELECT
    LOG_ID,
    ERROR_DATE,
    USERNAME,
    ERROR_CODE,
    ERROR_MESSAGE,
    DBMS_LOB.SUBSTR(ERROR_BACKTRACE, 1000, 1) AS ERROR_BACKTRACE
FROM ERROR_LOG
ORDER BY LOG_ID DESC
FETCH FIRST 5 ROWS ONLY;