# SQL vs Python Results Validation

## Project: IPL Match Strategy Analytics

### Objective
To validate the consistency of strategic analysis results generated using Python (Pandas) and MySQL.

### Dataset Validation

| Table | Python Rows | SQL Rows | Status |
|---|---:|---:|---|
| Matches | 1,095 | 1,095 | Passed |
| Deliveries | 260,920 | 260,920 | Passed |

### Phase-wise Analysis Validation

The following match phases were analyzed using both Python and SQL:

1. Powerplay (Overs 0–5)
2. Middle Overs (Overs 6–14)
3. Death Overs (Overs 15–19)

**Metrics compared:**
- Total runs
- Average runs per delivery

### Validation Result

Python and SQL analyses were performed using the same cleaned datasets and phase definitions.

The results were checked for consistency across both implementations.

### Conclusion

The SQL database import was successful, and row counts matched the original Python datasets. Phase-wise strategic analysis was also compared between Python and SQL.
