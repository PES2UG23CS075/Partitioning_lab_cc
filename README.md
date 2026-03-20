# Partitioning Lab: PostgreSQL & Cassandra

## Overview
This project demonstrates:
- Key-Range Partitioning (PostgreSQL)
- Hash/Consistent Hashing (Cassandra)
- Vertical Partitioning
- Secondary Indexing Concepts

---

## Observations

1. Range partitioning stores data based on timestamp ranges.
2. Inserting multiple records with the same timestamp leads to all data going into one partition.
3. This creates a hotspot where one partition is overloaded.
4. EXPLAIN query shows only one partition is accessed.
5. Cassandra uses hashing to distribute data evenly across nodes.
6. Similar keys are distributed to different nodes due to hash values.
7. Scatter/Gather indexing requires scanning all partitions.
8. Global indexing improves read speed but increases write cost.

---

## Learnings

1. Range partitioning is efficient for time-based queries.
2. It suffers from uneven load distribution (hotspots).
3. Consistent hashing ensures balanced data distribution.
4. Distributed systems prioritize scalability and load balancing.
5. Indexing introduces trade-offs between read and write performance.
6. Vertical partitioning improves I/O efficiency by separating large data.

---

## Conclusion

Range partitioning can lead to performance bottlenecks under skewed workloads, while hash-based partitioning (Cassandra) provides better scalability and load balancing.

---

## Note

Due to network constraints, Cassandra execution was analyzed conceptually.
