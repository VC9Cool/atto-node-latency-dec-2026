SET SESSION time_zone = '+00:00';

START TRANSACTION WITH CONSISTENT SNAPSHOT, READ ONLY;

-- Day 1
SET @from_utc = '2026-12-13 08:11:03';
SET @to_utc = DATE_ADD(@from_utc, INTERVAL 1 DAY);
WITH diffs AS (
    SELECT TIMESTAMPDIFF(MICROSECOND, received_at, persisted_at) / 1000.0
           AS latency_ms
    FROM `transaction`
    WHERE received_at >= @from_utc
      AND received_at < @to_utc
      AND persisted_at >= received_at
),
ranked AS (
    SELECT latency_ms,
           ROW_NUMBER() OVER (ORDER BY latency_ms) AS rn,
           COUNT(*) OVER () AS cnt
    FROM diffs
)
SELECT COUNT(*) AS sample_count,
       AVG(latency_ms) AS mean_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.50) THEN latency_ms END) AS p50_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.95) THEN latency_ms END) AS p95_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.99) THEN latency_ms END) AS p99_ms
FROM ranked;

-- Day 2
SET @from_utc = '2026-12-14 08:11:03';
SET @to_utc = DATE_ADD(@from_utc, INTERVAL 1 DAY);
WITH diffs AS (
    SELECT TIMESTAMPDIFF(MICROSECOND, received_at, persisted_at) / 1000.0
           AS latency_ms
    FROM `transaction`
    WHERE received_at >= @from_utc
      AND received_at < @to_utc
      AND persisted_at >= received_at
),
ranked AS (
    SELECT latency_ms,
           ROW_NUMBER() OVER (ORDER BY latency_ms) AS rn,
           COUNT(*) OVER () AS cnt
    FROM diffs
)
SELECT COUNT(*) AS sample_count,
       AVG(latency_ms) AS mean_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.50) THEN latency_ms END) AS p50_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.95) THEN latency_ms END) AS p95_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.99) THEN latency_ms END) AS p99_ms
FROM ranked;

-- Day 3
SET @from_utc = '2026-12-15 08:11:03';
SET @to_utc = DATE_ADD(@from_utc, INTERVAL 1 DAY);
WITH diffs AS (
    SELECT TIMESTAMPDIFF(MICROSECOND, received_at, persisted_at) / 1000.0
           AS latency_ms
    FROM `transaction`
    WHERE received_at >= @from_utc
      AND received_at < @to_utc
      AND persisted_at >= received_at
),
ranked AS (
    SELECT latency_ms,
           ROW_NUMBER() OVER (ORDER BY latency_ms) AS rn,
           COUNT(*) OVER () AS cnt
    FROM diffs
)
SELECT COUNT(*) AS sample_count,
       AVG(latency_ms) AS mean_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.50) THEN latency_ms END) AS p50_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.95) THEN latency_ms END) AS p95_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.99) THEN latency_ms END) AS p99_ms
FROM ranked;

-- Day 4
SET @from_utc = '2026-12-16 08:11:03';
SET @to_utc = DATE_ADD(@from_utc, INTERVAL 1 DAY);
WITH diffs AS (
    SELECT TIMESTAMPDIFF(MICROSECOND, received_at, persisted_at) / 1000.0
           AS latency_ms
    FROM `transaction`
    WHERE received_at >= @from_utc
      AND received_at < @to_utc
      AND persisted_at >= received_at
),
ranked AS (
    SELECT latency_ms,
           ROW_NUMBER() OVER (ORDER BY latency_ms) AS rn,
           COUNT(*) OVER () AS cnt
    FROM diffs
)
SELECT COUNT(*) AS sample_count,
       AVG(latency_ms) AS mean_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.50) THEN latency_ms END) AS p50_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.95) THEN latency_ms END) AS p95_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.99) THEN latency_ms END) AS p99_ms
FROM ranked;

-- Day 5
SET @from_utc = '2026-12-17 08:11:03';
SET @to_utc = DATE_ADD(@from_utc, INTERVAL 1 DAY);
WITH diffs AS (
    SELECT TIMESTAMPDIFF(MICROSECOND, received_at, persisted_at) / 1000.0
           AS latency_ms
    FROM `transaction`
    WHERE received_at >= @from_utc
      AND received_at < @to_utc
      AND persisted_at >= received_at
),
ranked AS (
    SELECT latency_ms,
           ROW_NUMBER() OVER (ORDER BY latency_ms) AS rn,
           COUNT(*) OVER () AS cnt
    FROM diffs
)
SELECT COUNT(*) AS sample_count,
       AVG(latency_ms) AS mean_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.50) THEN latency_ms END) AS p50_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.95) THEN latency_ms END) AS p95_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.99) THEN latency_ms END) AS p99_ms
FROM ranked;

-- Day 6
SET @from_utc = '2026-12-18 08:11:03';
SET @to_utc = DATE_ADD(@from_utc, INTERVAL 1 DAY);
WITH diffs AS (
    SELECT TIMESTAMPDIFF(MICROSECOND, received_at, persisted_at) / 1000.0
           AS latency_ms
    FROM `transaction`
    WHERE received_at >= @from_utc
      AND received_at < @to_utc
      AND persisted_at >= received_at
),
ranked AS (
    SELECT latency_ms,
           ROW_NUMBER() OVER (ORDER BY latency_ms) AS rn,
           COUNT(*) OVER () AS cnt
    FROM diffs
)
SELECT COUNT(*) AS sample_count,
       AVG(latency_ms) AS mean_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.50) THEN latency_ms END) AS p50_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.95) THEN latency_ms END) AS p95_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.99) THEN latency_ms END) AS p99_ms
FROM ranked;

-- Day 7
SET @from_utc = '2026-12-19 08:11:03';
SET @to_utc = DATE_ADD(@from_utc, INTERVAL 1 DAY);
WITH diffs AS (
    SELECT TIMESTAMPDIFF(MICROSECOND, received_at, persisted_at) / 1000.0
           AS latency_ms
    FROM `transaction`
    WHERE received_at >= @from_utc
      AND received_at < @to_utc
      AND persisted_at >= received_at
),
ranked AS (
    SELECT latency_ms,
           ROW_NUMBER() OVER (ORDER BY latency_ms) AS rn,
           COUNT(*) OVER () AS cnt
    FROM diffs
)
SELECT COUNT(*) AS sample_count,
       AVG(latency_ms) AS mean_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.50) THEN latency_ms END) AS p50_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.95) THEN latency_ms END) AS p95_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.99) THEN latency_ms END) AS p99_ms
FROM ranked;

-- Week
SET @from_utc = '2026-12-13 08:11:03';
SET @to_utc = DATE_ADD(@from_utc, INTERVAL 7 DAY);
WITH diffs AS (
    SELECT TIMESTAMPDIFF(MICROSECOND, received_at, persisted_at) / 1000.0
           AS latency_ms
    FROM `transaction`
    WHERE received_at >= @from_utc
      AND received_at < @to_utc
      AND persisted_at >= received_at
),
ranked AS (
    SELECT latency_ms,
           ROW_NUMBER() OVER (ORDER BY latency_ms) AS rn,
           COUNT(*) OVER () AS cnt
    FROM diffs
)
SELECT COUNT(*) AS sample_count,
       AVG(latency_ms) AS mean_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.50) THEN latency_ms END) AS p50_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.95) THEN latency_ms END) AS p95_ms,
       MAX(CASE WHEN rn = CEIL(cnt * 0.99) THEN latency_ms END) AS p99_ms
FROM ranked;

-- Raw observations for the same full week, including rows excluded from the summaries

SELECT received_at, persisted_at,
       TIMESTAMPDIFF(MICROSECOND, received_at, persisted_at) / 1000.0 AS latency_ms
FROM `transaction`
WHERE received_at >= @from_utc AND received_at < @to_utc
ORDER BY received_at, persisted_at;

COMMIT;
