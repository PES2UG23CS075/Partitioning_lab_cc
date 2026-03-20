import psycopg2
from datetime import datetime

# Connect to PostgreSQL
conn = psycopg2.connect(
    host="localhost",
    database="postgres",
    user="postgres",
    password="password123"
)

cur = conn.cursor()

# Simulating HOTSPOT
today = datetime.now()

for i in range(1000):
    cur.execute(
        "INSERT INTO sensor_readings (sensor_id, reading_value, recorded_at) VALUES (%s, %s, %s)",
        (i, 25.5, today)
    )

conn.commit()

# Check which partition is used
cur.execute("EXPLAIN SELECT * FROM sensor_readings WHERE recorded_at = %s", (today,))

print("Query Plan:", cur.fetchone())

cur.close()
conn.close()
