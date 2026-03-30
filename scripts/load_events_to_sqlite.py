import sqlite3
import pandas as pd
from pathlib import Path

project_root = Path(__file__).resolve().parents[1]
csv_path = project_root / "data" / "raw" / "events.csv"
db_path = project_root / "data" / "raw" / "funnel.db"

df = pd.read_csv(csv_path)

conn = sqlite3.connect(db_path)
df.to_sql("events", conn, if_exists="replace", index=False)

cur = conn.cursor()
cur.execute("SELECT COUNT(*) FROM events;")
count = cur.fetchone()[0]
print(f"Loaded {count} rows into events table.")

conn.close()