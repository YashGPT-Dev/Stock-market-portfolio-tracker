# 📈 Stock Market Portfolio Tracker

A SQL-powered portfolio analytics dashboard built using **SQLite**, **Streamlit**, **Pandas**, and **Plotly**.

This project uses historical **Nifty 50 stock market data (2000–2021)** to simulate portfolio transactions and generate advanced portfolio analytics including holdings, weighted cost basis, realized profit/loss, and unrealized profit/loss.

---

## 🚀 Features

- Portfolio Holdings Tracking
- Weighted Average Cost Basis Calculation
- Realized Profit & Loss Analysis
- Unrealized Profit & Loss Analysis
- Interactive Dashboard using Streamlit
- SQL-Based Portfolio Analytics
- Historical Nifty 50 Stock Database
- Data Processing Pipeline using Python

---

## 🛠 Tech Stack

### Database

- SQLite

### Backend

- Python
- Pandas

### Dashboard

- Streamlit
- Plotly

### Analytics

- SQL
- CTEs
- Aggregations
- Portfolio Valuation Queries

---

## 📂 Project Structure

```text
stock-market-portfolio-tracker/

dashboard/
└── app.py

data/
└── archive (1)/
    ├── ADANIPORTS.csv
    ├── ASIANPAINT.csv
    ├── ...
    └── ZEETELE.csv

database/
├── current_holdings.sql
├── portfolio_timeline.sql
├── realized_pnl.sql
├── schema.sql
├── seed.sql
├── unrealized_pnl.sql
└── weighted_cost.sql

etl/
└── load_csv.py

README.md
requirements.txt
```

## 📊 Database Schema

### historical_prices

Stores historical stock price information.

| Column      | Description    |
| ----------- | -------------- |
| ticker      | Stock Symbol   |
| trade_date  | Trading Date   |
| open_price  | Opening Price  |
| high_price  | Highest Price  |
| low_price   | Lowest Price   |
| close_price | Closing Price  |
| volume      | Trading Volume |

### users

Stores portfolio users.

### transactions

Stores BUY and SELL orders.

---

## 📈 Analytics Implemented

### Current Holdings

Calculates active shares held for each stock.

### Weighted Average Cost Basis

Computes average acquisition cost across multiple purchase levels.

### Realized Profit/Loss

Calculates profits generated from completed SELL transactions.

### Unrealized Profit/Loss

Calculates potential profit based on the latest available stock price.

---

## ⚡ Setup Instructions

### Clone Repository

```bash
git clone https://github.com/YashGPT-Dev/Stock-market-portfolio-tracker.git

cd Stock-market-portfolio-tracker
```

### Install Dependencies

```bash
pip install -r requirements.txt
```

### Create Database

```bash
python etl/load_csv.py
```

### Launch Dashboard

```bash
streamlit run dashboard/app.py
```

---

## 📸 Dashboard Preview

Add screenshots here after launching the application.

Example:

- Portfolio Holdings
- Profit & Loss Analytics
- Portfolio Allocation Chart

---

## 🎯 Future Enhancements

- Portfolio Growth Timeline
- Candlestick Charts
- Stock Comparison Dashboard
- Multi-User Support
- Portfolio Performance Metrics
- Sector Allocation Analysis

---

## 👨‍💻 Author

Yash Gupta

Computer Science Student | Data Analytics Enthusiast | Python & SQL Developer
