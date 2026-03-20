-- PHASE 1: RANGE PARTITIONING

CREATE TABLE sensor_readings (
    sensor_id INT,
    reading_value FLOAT,
    recorded_at TIMESTAMP NOT NULL
) PARTITION BY RANGE (recorded_at);

-- Partitions (Quarter-wise)

CREATE TABLE readings_q1 PARTITION OF sensor_readings
FOR VALUES FROM ('2026-01-01') TO ('2026-04-01');

CREATE TABLE readings_q2 PARTITION OF sensor_readings
FOR VALUES FROM ('2026-04-01') TO ('2026-07-01');

CREATE TABLE readings_q3 PARTITION OF sensor_readings
FOR VALUES FROM ('2026-07-01') TO ('2026-10-01');

CREATE TABLE readings_q4 PARTITION OF sensor_readings
FOR VALUES FROM ('2026-10-01') TO ('2027-01-01');

-- PHASE 2: VERTICAL PARTITIONING

CREATE TABLE user_metadata (
    user_id INT PRIMARY KEY,
    first_name TEXT,
    email TEXT
);

CREATE TABLE user_blobs (
    user_id INT REFERENCES user_metadata(user_id),
    photo_large BYTEA,
    thumbnail_small BYTEA
);
