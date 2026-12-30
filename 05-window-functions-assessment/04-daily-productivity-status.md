
# Question 04: Tracking Daily Productivity Status

## 1. Business Scenario

The warehouse operations manager wants to monitor employees' daily productivity changes compared with their previous recorded workday.

The manager wants to identify whether each employee's productivity improved, declined, or remained unchanged.

## 2. Requirements

Write a SQL query that returns:

- employeeId
- employeeName
- workDate
- UPH
- previous_workday_UPH
- UPH_change
- productivity_status

Additional requirements:

- Compare each employee's UPH with their previous recorded workday.
- Calculate the difference as current UPH minus previous workday UPH.
- Classify each record:
  - `Improved` if UPH increased.
  - `Declined` if UPH decreased.
  - `No Change` if UPH stayed the same.
- Exclude the first recorded workday for each employee because there is no previous UPH to compare.
- Sort by employeeId and workDate.

## 3. Source Table

**Table name:** `employee_daily_productivity`

| employeeId | employeeName | workDate | UPH |
|---:|---|---|---:|
| 101 | John | 2026-12-26 | 40 |
| 101 | John | 2026-12-27 | 48 |
| 101 | John | 2026-12-29 | 48 |
| 102 | Mary | 2026-12-26 | 55 |
| 102 | Mary | 2026-12-28 | 50 |
| 102 | Mary | 2026-12-29 | 60 |
| 103 | David | 2026-12-27 | 35 |
| 103 | David | 2026-12-28 | 42 |
| 103 | David | 2026-12-29 | 38 |

## 4. SQL Solution

```sql
SELECT
    employeeId,
    employeeName,
    workDate,
    UPH,
    previous_workday_UPH,
    UPH_change,
    productivity_status
FROM (
    SELECT
        employeeId,
        employeeName,
        workDate,
        UPH,
        LAG(UPH) OVER (
            PARTITION BY employeeId
            ORDER BY workDate
        ) AS previous_workday_UPH,
        UPH - LAG(UPH) OVER (
            PARTITION BY employeeId
            ORDER BY workDate
        ) AS UPH_change,
        CASE
            WHEN UPH - LAG(UPH) OVER (
                PARTITION BY employeeId
                ORDER BY workDate
            ) > 0 THEN 'Improved'
            WHEN UPH - LAG(UPH) OVER (
                PARTITION BY employeeId
                ORDER BY workDate
            ) < 0 THEN 'Declined'
            ELSE 'No Change'
        END AS productivity_status
    FROM employee_daily_productivity
) AS productivity
WHERE previous_workday_UPH IS NOT NULL
ORDER BY employeeId, workDate;
```

## 5. Expected Result

| employeeId | employeeName | workDate | UPH | previous_workday_UPH | UPH_change | productivity_status |
|---:|---|---|---:|---:|---:|---|
| 101 | John | 2026-12-27 | 48 | 40 | 8 | Improved |
| 101 | John | 2026-12-29 | 48 | 48 | 0 | No Change |
| 102 | Mary | 2026-12-28 | 50 | 55 | -5 | Declined |
| 102 | Mary | 2026-12-29 | 60 | 50 | 10 | Improved |
| 103 | David | 2026-12-28 | 42 | 35 | 7 | Improved |
| 103 | David | 2026-12-29 | 38 | 42 | -4 | Declined |

## 6. Explanation

### LAG()

`LAG(UPH)` retrieves the UPH from the previous recorded workday for the same employee.

### PARTITION BY

`PARTITION BY employeeId` separates records by employee so that one employee's productivity is never compared with another employee's productivity.

### ORDER BY

`ORDER BY workDate` establishes the chronological sequence used by the window function.

### Productivity Change

`UPH - previous_workday_UPH` calculates the difference between current and previous productivity.

- Positive value: productivity improved.
- Negative value: productivity declined.
- Zero: no change.

### CASE Expression

The `CASE` expression classifies each employee's productivity status based on the calculated difference.

### Subquery and Filtering

The inner query calculates the previous workday UPH, productivity change, and status.

The outer query filters out records where `previous_workday_UPH IS NULL`.

This is necessary because the first recorded workday for each employee has no previous record.

## 7. Key Learning

- Use `LAG()` to compare current and previous records.
- Use `PARTITION BY` to perform calculations separately for each employee.
- Use `ORDER BY` inside `OVER()` to establish the calculation sequence.
- Use `CASE` to classify results based on conditions.
- Use a subquery to filter results based on calculated window function values.
- Understand the difference between NULL values and zero.
- Keep sorting in the outer query when using a derived table.

## 8. Assessment

**Score: 9/10**

Skills demonstrated:

- Window functions with `LAG()`.
- Employee-level partitioning.
- Chronological ordering.
- Conditional classification using `CASE`.
- Subquery filtering.
- NULL handling.
