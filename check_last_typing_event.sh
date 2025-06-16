#!/bin/bash

# Activate virtual environment (assuming in project root)
source .venv/bin/activate

# Create a temp Python script
cat > check_event_tmp.py <<EOF
import sqlite3
from pathlib import Path

db_path = Path("backend") / "myproject" / "db.sqlite3"
conn = sqlite3.connect(db_path)
cursor = conn.cursor()

try:
    cursor.execute("SELECT timestamp FROM text_analysis_typingevent ORDER BY timestamp DESC LIMIT 1")
    row = cursor.fetchone()
    if row:
        print("✅ Latest typing event timestamp:", row[0])
    else:
        print("⚠️ No typing events found.")
except Exception as e:
    print("❌ Error querying typing events:", e)
finally:
    conn.close()
EOF

# Run the Python script
python check_event_tmp.py

# Clean up
rm check_event_tmp.py
