/*
This report will help identify:
- SQL statements consuming the most cumulative database time.
- Statements with high logical reads.
- Statements with high physical reads.
- SQL statements with poor execution efficiency.
*/


SET LINESIZE 220
SET PAGESIZE 100

SELECT
    SQL_ID,
    CHILD_NUMBER,
    EXECUTIONS,
    ROUND(ELAPSED_TIME / 1000000, 3) AS ELAPSED_SEC,
    ROUND(
        ELAPSED_TIME / NULLIF(EXECUTIONS, 0) / 1000,
        2
    ) AS AVG_ELAPSED_MS,
    BUFFER_GETS,
    DISK_READS,
    ROWS_PROCESSED,
    PARSE_CALLS,
    LAST_ACTIVE_TIME
FROM V$SQL
WHERE EXECUTIONS > 0
ORDER BY ELAPSED_TIME DESC
FETCH FIRST 20 ROWS ONLY;
