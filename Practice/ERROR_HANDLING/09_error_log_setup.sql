
-- Error logging infrastructure
-- Step 1: Create error log table

CREATE TABLE error_log (
    log_id          NUMBER PRIMARY KEY,
    error_date      TIMESTAMP DEFAULT SYSTIMESTAMP,
    username        VARCHAR2(128),
    error_code      NUMBER,
    error_message   VARCHAR2(4000),
    error_stack     CLOB,
    error_backtrace CLOB,
    call_stack      CLOB
);

-- Step 2: Create sequence

CREATE SEQUENCE error_log_seq
    START WITH 1
    INCREMENT BY 1
    NOCACHE;
