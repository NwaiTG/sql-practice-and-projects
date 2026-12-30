
# Question 02: Tracking Daily Productivity Changes

## 1. Business Scenario

The warehouse operations manager wants to monitor whether employees are improving or declining in productivity compared with their previous recorded workday.

The manager wants to identify how much each employee's UPH has changed from one workday to the next.

## 2. Requirements

Write a SQL query that returns:

- employeeId
- employeeName
- workDate
- UPH
- previous_workday_UPH
- UPH_change

Additional requirements:
- Compare each employee's UPH with their previous recorded workday.
- Calculate the difference as current UPH minus previous workday UPH.
- Calculate separately for each employee.
- If an employee has no previous record, show NULL for both previous UPH and UPH change.
- Sort by employeeId and workDate.

## 3. Source Table

**Table name:** `employee_daily_productivity`

| employeeId | employeeName | workDate | UPH |
|---:|---|---|---:|
| 101 | John | 2026-12-26 | 40 |
| 101 | John | 2026-12-27 | 48 |
| 101 | John | 2026-12-29 | 52 |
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
    LAG(UPH) OVER (
        PARTITION BY employeeId
        ORDER BY workDate
    ) AS previous_workday_UPH,
    UPH - LAG(UPH) OVER (
        PARTITION BY employeeId
        ORDER BY workDate
    ) AS UPH_change
FROM employee_daily_productivity
ORDER BY employeeId, workDate;
```

## 5. Expected Result

| employeeId | employeeName | workDate | UPH | previous_workday_UPH | UPH_change |
|---:|---|---|---:|---:|---:|
| 101 | John | 2026-12-26 | 40 | NULL | NULL |
| 101 | John | 2026-12-27 | 48 | 40 | 8 |
| 101 | John | 2026-12-29 | 52 | 48 | 4 |
| 102 | Mary | 2026-12-26 | 55 | NULL | NULL |
| 102 | Mary | 2026-12-28 | 50 | 55 | -5 |
| 102 | Mary | 2026-12-29 | 60 | 50 | 10 |
| 103 | David | 2026-12-27 | 35 | NULL | NULL |
| 103 | David | 2026-12-28 | 42 | 35 | 7 |
| 103 | David | 2026-12-29 | 38 | 42 | -4 |

## 6. Explanation

- `PARTITION BY employeeId` separates records for each employee.
- `ORDER BY workDate` inside `OVER()` establishes the sequence of records for each employee.
- `LAG(UPH)` retrieves the UPH from the previous recorded workday.
- `UPH - LAG(UPH)` calculates the productivity change.
- A positive value indicates productivity increased.
- A negative value indicates productivity decreased.
- NULL indicates there is no previous recorded workday.

## 7. Key Learning

- `LAG()` retrieves a value from a previous row.
- `PARTITION BY` separates calculations by employee.
- `ORDER BY` inside `OVER()` controls the calculation sequence.
- The final `ORDER BY` controls the display order of the results.
- The previous recorded workday does not necessarily mean the previous calendar day.
