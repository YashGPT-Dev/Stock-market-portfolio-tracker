-- ====================================
-- HISTORICAL PRICES
-- ====================================

CREATE TABLE IF NOT EXISTS historical_prices (

    ticker TEXT NOT NULL,

    trade_date DATE NOT NULL,

    open_price REAL,

    high_price REAL,

    low_price REAL,

    close_price REAL,

    volume INTEGER,

    PRIMARY KEY (ticker, trade_date)

);


-- ====================================
-- USERS
-- ====================================

CREATE TABLE IF NOT EXISTS users (

    user_id INTEGER PRIMARY KEY AUTOINCREMENT,

    full_name TEXT NOT NULL,

    email TEXT UNIQUE NOT NULL,

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP

);


-- ====================================
-- TRANSACTIONS
-- ====================================

CREATE TABLE IF NOT EXISTS transactions (

    transaction_id INTEGER PRIMARY KEY AUTOINCREMENT,

    user_id INTEGER NOT NULL,

    ticker TEXT NOT NULL,

    transaction_type TEXT NOT NULL
        CHECK(transaction_type IN ('BUY','SELL')),

    quantity INTEGER NOT NULL,

    price_per_share REAL NOT NULL,

    transaction_date DATE NOT NULL,

    brokerage_fee REAL DEFAULT 0,

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(user_id)
    REFERENCES users(user_id)

);


-- ====================================
-- INDEXES
-- ====================================

CREATE INDEX IF NOT EXISTS idx_txn_user
ON transactions(user_id);

CREATE INDEX IF NOT EXISTS idx_txn_ticker
ON transactions(ticker);

CREATE INDEX IF NOT EXISTS idx_txn_date
ON transactions(transaction_date);

CREATE INDEX IF NOT EXISTS idx_price_date
ON historical_prices(trade_date);

CREATE INDEX IF NOT EXISTS idx_price_ticker
ON historical_prices(ticker);