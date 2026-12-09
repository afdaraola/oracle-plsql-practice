/*
What we're designing:
- log_error is the public procedure.
- The error code and message are mandatory.
- Stack, backtrace and call stack are optional.
- Any application package can call this procedure without knowing how the logging table works.
*/



CREATE OR REPLACE PACKAGE error_log_pkg AS

    PROCEDURE log_error (
        p_error_code      IN NUMBER,
        p_error_message   IN VARCHAR2,
        p_error_stack     IN CLOB DEFAULT NULL,
        p_error_backtrace IN CLOB DEFAULT NULL,
        p_call_stack      IN CLOB DEFAULT NULL
    );

END error_log_pkg;
/
