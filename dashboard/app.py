import streamlit as st
import sqlite3
import pandas as pd
import plotly.express as px

st.set_page_config(
    page_title="Stock Portfolio Tracker",
    layout="wide"
)

conn = sqlite3.connect("database/portfolio.db")

st.title("📈 Stock Market Portfolio Tracker")

# --------------------------
# Holdings
# --------------------------

with open("database/current_holdings.sql") as f:
    holdings_query = f.read()

holdings = pd.read_sql(holdings_query, conn)

st.subheader("Current Holdings")

st.dataframe(
    holdings,
    use_container_width=True
)

# --------------------------
# Weighted Cost
# --------------------------

with open("database/weighted_cost.sql") as f:
    cost_query = f.read()

cost_df = pd.read_sql(cost_query, conn)

st.subheader("Average Cost Basis")

st.dataframe(
    cost_df,
    use_container_width=True
)

# --------------------------
# Realized PNL
# --------------------------

with open("database/realized_pnl.sql") as f:
    realized_query = f.read()

realized_df = pd.read_sql(realized_query, conn)

st.subheader("Realized Profit")

st.dataframe(
    realized_df,
    use_container_width=True
)

# --------------------------
# Unrealized PNL
# --------------------------

with open("database/unrealized_pnl.sql") as f:
    unrealized_query = f.read()

unrealized_df = pd.read_sql(
    unrealized_query,
    conn
)

st.subheader("Unrealized Profit")

st.dataframe(
    unrealized_df,
    use_container_width=True
)

# --------------------------
# Pie Chart
# --------------------------

fig = px.pie(
    holdings,
    names="ticker",
    values="net_shares",
    title="Portfolio Allocation"
)

st.plotly_chart(
    fig,
    use_container_width=True
)

conn.close()