import sqlite3
import pandas as pd
from pathlib import Path

# --------------------------------
# PATHS
# --------------------------------

BASE_DIR = Path(__file__).resolve().parent.parent

DB_FILE = BASE_DIR / "database" / "portfolio.db"
SCHEMA_FILE = BASE_DIR / "database" / "schema.sql"
SEED_FILE = BASE_DIR / "database" / "seed.sql"

DATA_FOLDER = BASE_DIR / "data" / "archive (1)"

# --------------------------------
# DATABASE CONNECTION
# --------------------------------

conn = sqlite3.connect(DB_FILE)
cursor = conn.cursor()

# --------------------------------
# CREATE TABLES
# --------------------------------

with open(SCHEMA_FILE, "r", encoding="utf-8") as f:
    cursor.executescript(f.read())

print("✅ Schema Created")

# --------------------------------
# SEED DATA
# --------------------------------

with open(SEED_FILE, "r", encoding="utf-8") as f:
    cursor.executescript(f.read())

print("✅ Seed Data Inserted")

# --------------------------------
# LOAD ALL CSV FILES
# --------------------------------

all_data = []

csv_files = list(DATA_FOLDER.glob("*.csv"))

print(f"\nFound {len(csv_files)} CSV files\n")

for file in csv_files:

    try:

        df = pd.read_csv(file)

        df = df.rename(columns={
            "Date": "trade_date",
            "Symbol": "ticker",
            "Open": "open_price",
            "High": "high_price",
            "Low": "low_price",
            "Close": "close_price",
            "Volume": "volume"
        })

        df = df[
            [
                "ticker",
                "trade_date",
                "open_price",
                "high_price",
                "low_price",
                "close_price",
                "volume"
            ]
        ]

        all_data.append(df)

        print(f"Loaded {file.name}")

    except Exception as e:

        print(f"Failed: {file.name}")
        print(e)

# --------------------------------
# MERGE ALL STOCKS
# --------------------------------

historical_df = pd.concat(all_data, ignore_index=True)

historical_df["trade_date"] = pd.to_datetime(
    historical_df["trade_date"]
)

historical_df = historical_df.drop_duplicates()

# --------------------------------
# INSERT INTO SQLITE
# --------------------------------

historical_df.to_sql(
    "historical_prices",
    conn,
    if_exists="replace",
    index=False
)

print("\n✅ Historical Prices Imported")
print(f"Rows Imported: {len(historical_df):,}")

conn.commit()
conn.close()

print("\n🚀 Database Ready")