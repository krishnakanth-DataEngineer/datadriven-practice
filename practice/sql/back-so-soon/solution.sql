SELECT DISTINCT
    t1.user_id,
    t1.transaction_date
FROM transactions t1
JOIN transactions t2
    ON t1.user_id = t2.user_id 
        AND DATE_DIFF('day', t1.transaction_date, t2.transaction_date)
        BETWEEN 1 AND 7
