
/*
A key performance-tuning lesson
When investigating SQL in an enterprise banking environment, I recommend prioritizing these indicators:
1. High cumulative elapsed time — overall workload impact.
2. High average elapsed time — expensive individual executions.
3. High average buffer gets — logical I/O consumption.
4. High disk reads — physical I/O pressure.
5. Large differences between estimated and actual rows — possible optimizer cardinality issues.
*/

SET LINESIZE 220
SET PAGESIZE 100

SELECT
    PARSING_SCHEMA_NAME,
    SQL_ID,
    CHILD_NUMBER,
    EXECUTIONS,
    ROUND(ELAPSED_TIME / 1000000, 2) AS TOTAL_ELAPSED_SEC,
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
    ROWS_PROCESSED,
    SUBSTR(SQL_TEXT, 1, 100) AS SQL_TEXT
FROM V$SQL
WHERE EXECUTIONS > 0
  AND PARSING_SCHEMA_NAME NOT IN ('SYS', 'SYSTEM')
  AND SQL_TEXT NOT LIKE '%DBMS_STATS%'
  AND SQL_TEXT NOT LIKE '%DBMS_AUTOTASK%'
ORDER BY ELAPSED_TIME DESC
FETCH FIRST 20 ROWS ONLY;
