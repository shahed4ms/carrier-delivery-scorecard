WITH classified AS (
    SELECT carrier,
        CASE
            WHEN delivered_on <= :as_of AND delivered_on <= promised_on THEN 'on_time'
            WHEN delivered_on <= :as_of THEN 'late'
            WHEN promised_on < :as_of THEN 'overdue'
            ELSE 'pending'
        END AS status
    FROM shipments
)
SELECT carrier,
    SUM(CASE WHEN status = 'on_time' THEN 1 ELSE 0 END) AS on_time,
    SUM(CASE WHEN status = 'late' THEN 1 ELSE 0 END) AS late,
    SUM(CASE WHEN status = 'overdue' THEN 1 ELSE 0 END) AS overdue,
    SUM(CASE WHEN status = 'pending' THEN 1 ELSE 0 END) AS pending
FROM classified
GROUP BY carrier
ORDER BY carrier;
