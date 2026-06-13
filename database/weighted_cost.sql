SELECT

    ticker,

    ROUND(
        SUM(quantity * price_per_share)
        /
        SUM(quantity),
        2
    ) AS avg_cost

FROM transactions

WHERE user_id = 1
AND transaction_type = 'BUY'

GROUP BY ticker

ORDER BY ticker;