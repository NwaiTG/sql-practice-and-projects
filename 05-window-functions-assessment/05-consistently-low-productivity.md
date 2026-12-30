
# Question 05: Identifying Employees With Consistently Low Productivity

## 1. Business Scenario

The warehouse operations manager wants to identify employees whose productivity has been consistently below 45 UPH over their last three recorded workdays.

The manager wants to review employees who may need additional training or support.

## 2. Requirements

Write a SQL query that returns:

- employeeId
- employeeName
- workDate
- UPH
- three_day_avg_UPH

Additional requirements:

- Calculate each employee's average UPH over the current workday and up to two previous recorded workdays.
- Calculate separately for each employee.
- Return records where the calculated average is below 45 UPH.
- Include only employees who have at least three recorded workdays.
- Sort by employeeId and workDate.

## 3. Source Table

**Table name:** `employee_daily_productivity`

| employeeId | employeeName | workDate | UPH |
|---:|---|---|---:|
| 101 | John | 2026-12-26 | 40 |
| 101 | John | 2026-12-27 | 42 |
| 101 | John | 2026-12-28 | 44 |
| 101 | John | 2026-12-29 | 50 |
| 102 | Mary | 2026-12-26 | 55 |
| 102 | Mary | 2026-12-27 | 50 |
| 102 | Mary | 2026-12-28 | 45 |
| 102 | Mary | 2026-12-29 | 40 |
| 103 | David | 2026-12-26 | 30 |
| 103 | David | 2026-12-27 | 35 |
| 103 | David | 2026-12-28 | 40 |
| 103 | David | 2026-12-29 | 38 |
| 104 | Sarah | 2026-12-28 | 42 |
| 104 | Sarah | 2026-12-29 | 44 |

## 4. SQL Solution

```sql
WITH productivity AS (
    SELECT
        employeeId,
        employeeName,
        workDate,
        UPH,
        COUNT(*) OVER (
            PARTITION BY employeeId
        ) AS row_count,
        AVG(UPH) OVER (
            PARTITION BY employeeId
            ORDER BY workDate
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ) AS three_day_avg_UPH
    FROM employee_daily_productivity
)
SELECT
    employeeId,
    employeeName,
    workDate,
    UPH,
    three_day_avg_UPH
FROM productivity
WHERE three_day_avg_UPH < 45
    AND row_count >= 3
ORDER BY employeeId, workDate;
```

## 5. Expected Result

| employeeId | employeeName | workDate | UPH | three_day_avg_UPH |
|---:|---|---|---:|---:|
| 101 | John | 2026-12-26 | 40 | 40.00 |
| 101 | John | 2026-12-27 | 42 | 41.00 |
| 101 | John | 2026-12-28 | 44 | 42.00 |
| 102 | Mary | 2026-12-28 | 45 | 50.00 |
| 103 | David | 2026-12-26 | 30 | 30.00 |
| 103 | David | 2026-12-27 | 35 | 32.50 |
| 103 | David | 2026-12-28 | 40 | 35.00 |
| 103 | David | 2026-12-29 | 38 | 37.67 |

## 6. Explanation

### COUNT(*) OVER (PARTITION BY employeeId)

Counts the total number of recorded workdays for each employee.

All rows belonging to the same employee receive the same count.

### AVG() OVER (PARTITION BY employeeId ORDER BY workDate)

Calculates the average UPH separately for each employee, using the specified window frame.

### Window Frame

```sql
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
```

Includes:
- Two previous rows.
- The current row.

This calculates a moving average using up to three recorded workdays.

### CTE

The CTE named `productivity` calculates:

- Total recorded rows per employee.
- Three-day moving average UPH.

The outer query filters the calculated results.

### Filtering

- `three_day_avg_UPH < 45` returns records with an average below 45.
- `row_count >= 3` ensures the employee has at least three recorded workdays.

## 7. Key Learning

- Use `COUNT(*) OVER (PARTITION BY employeeId)` to count all rows per employee while preserving individual records.
- Use window frames to calculate moving averages.
- Understand the difference between a full-partition count and a moving-frame count.
- Use CTEs to organize complex queries.
- Filter calculated window-function results in an outer query.
- Understand that a three-row moving average can use fewer than three rows at the beginning of a partition.

## 8. Assessment

**Score: 9/10**

Skills demonstrated:

- Moving average calculations.
- Window frame specifications.
- Partitioning and ordering.
- Counting rows using window functions.
- CTEs and filtering.
- Combining multiple window calculations.
