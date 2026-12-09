/*
 means:
- The caller can roll back its business transaction.
- The error log insert has its own transaction.
- The COMMIT inside log_error commits only the logging transaction.
- The logging record survives the caller's rollback.
*/

CREATE OR REPLACE PACKAGE BODY error_log_pkg AS

    PROCEDURE log_error (
        p_error_code      IN NUMBER,
        p_error_message   IN VARCHAR2,
        p_error_stack     IN CLOB DEFAULT NULL,
        p_error_backtrace IN CLOB DEFAULT NULL,
        p_call_stack      IN CLOB DEFAULT NULL
    )
    AS
        PRAGMA AUTONOMOUS_TRANSACTION;
    BEGIN
        INSERT INTO error_log (
            log_id,
            error_date,
            username,
            error_code,
            error_message,
            error_stack,
            error_backtrace,
            call_stack
        )
        VALUES (
            error_log_seq.NEXTVAL,
            SYSTIMESTAMP,
            SYS_CONTEXT('USERENV', 'SESSION_USER'),
            p_error_code,
            p_error_message,
            p_error_stack,
            p_error_backtrace,
            p_call_stack
        );

        COMMIT;

    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            RAISE;
    END log_error;

END error_log_pkg;
/
