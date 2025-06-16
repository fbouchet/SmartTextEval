# Activate the virtual environment
. .\.venv\Scripts\Activate.ps1

# Create a temp Python script
$tempPy = "check_event_tmp.py"
@"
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
"@ | Set-Content $tempPy

# Run it
python $tempPy

# Clean up
Remove-Item $tempPy
