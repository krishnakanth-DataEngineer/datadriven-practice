SELECT
    svc_name,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN LOWER(status) IN ('failed', 'rolled_back')
                THEN 1 ELSE 0
            END
        ) /
        NULLIF(
            SUM(
                CASE
                    WHEN LOWER(status) <> 'in_progress'
                    THEN 1 ELSE 0
                END
            ), 0
        ), 2
    ) AS failure_pct,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN LOWER(status) IN ('failed', 'rolled_back')
                THEN COALESCE(dur_secs, 0)
                ELSE 0
            END
        ) /
        NULLIF(SUM(COALESCE(dur_secs, 0)), 0), 2
    ) AS failure_time_pct

FROM deploy_logs
GROUP BY svc_name
ORDER BY svc_name;
