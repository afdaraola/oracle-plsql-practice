/*
What makes this report useful?
Metric	What to investigate
Average elapsed time	Expensive executions
Average buffer gets	Excessive logical reads
Average disk reads	Storage-intensive SQL
Average rows	Large result sets or unexpected cardinality
--explain the query below and what it does

*/

SET LINESIZE 220
SET PAGESIZE 100

SELECT
    SQL_ID,
    CHILD_NUMBER,
    EXECUTIONS,
    ROUND(ELAPSED_TIME / 1000000, 3) AS TOTAL_ELAPSED_SEC,
    ROUND(
        ELAPSED_TIME / NULLIF(EXECUTIONS, 0) / 1000,
        2
    ) AS AVG_ELAPSED_MS,
    ROUND(
        BUFFER_GETS / NULLIF(EXECUTIONS, 0),
        2
    ) AS AVG_BUFFER_GETS,
    ROUND(
        DISK_READS / NULLIF(EXECUTIONS, 0),
        2
    ) AS AVG_DISK_READS,
    ROUND(
        ROWS_PROCESSED / NULLIF(EXECUTIONS, 0),
        2
    ) AS AVG_ROWS,
    SQL_TEXT
FROM V$SQL
WHERE EXECUTIONS > 0
  AND SQL_TEXT NOT LIKE '%V$SQL%'
ORDER BY
    AVG_BUFFER_GETS DESC
FETCH FIRST 20 ROWS ONLY;
