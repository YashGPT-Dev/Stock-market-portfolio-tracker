WITH avg_buy_cost AS
(
    SELECT

        ticker,

        SUM(quantity * price_per_share)
        /
        SUM(quantity) AS avg_cost

    FROM transactions

    WHERE transaction_type = 'BUY'
    AND user_id = 1

    GROUP BY ticker
)

SELECT

    t.ticker,

    ROUND(
        SUM(
            (t.price_per_share - a.avg_cost)
            * t.quantity
        ),
        2
    ) AS realized_profit

FROM transactions t

JOIN avg_buy_cost a
ON t.ticker = a.ticker

WHERE t.transaction_type = 'SELL'
AND t.user_id = 1

GROUP BY t.ticker

ORDER BY realized_profit DESC;