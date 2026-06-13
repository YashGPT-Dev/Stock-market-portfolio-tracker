SELECT

    ticker,

    SUM(
        CASE
            WHEN transaction_type = 'BUY'
                THEN quantity
            ELSE -quantity
        END
    ) AS net_shares

FROM transactions

WHERE user_id = 1

GROUP BY ticker

HAVING net_shares > 0

ORDER BY ticker;