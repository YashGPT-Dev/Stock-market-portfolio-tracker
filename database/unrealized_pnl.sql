WITH holdings AS
(
    SELECT

        ticker,

        SUM(
            CASE
                WHEN transaction_type='BUY'
                THEN quantity
                ELSE -quantity
            END
        ) AS shares

    FROM transactions

    WHERE user_id = 1

    GROUP BY ticker
),

avg_cost AS
(
    SELECT

        ticker,

        SUM(quantity * price_per_share)
        /
        SUM(quantity) AS avg_price

    FROM transactions

    WHERE user_id = 1
    AND transaction_type='BUY'

    GROUP BY ticker
),

latest_date AS
(
    SELECT

        ticker,

        MAX(trade_date) AS latest_trade_date

    FROM historical_prices

    GROUP BY ticker
)

SELECT

    h.ticker,

    h.shares,

    ROUND(a.avg_price,2) AS avg_cost,

    hp.close_price AS latest_price,

    ROUND(
        (hp.close_price - a.avg_price)
        * h.shares,
        2
    ) AS unrealized_pnl

FROM holdings h

JOIN avg_cost a
ON h.ticker = a.ticker

JOIN latest_date ld
ON h.ticker = ld.ticker

JOIN historical_prices hp
ON hp.ticker = ld.ticker
AND hp.trade_date = ld.latest_trade_date

ORDER BY unrealized_pnl DESC;