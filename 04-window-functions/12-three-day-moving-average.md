# Exercise 12: Tracking a 3-Day Moving Average of Employee Productivity

## 1. Business Scenario
The warehouse manager wants to monitor employees' productivity trends rather than focusing only on their daily UPH.

The manager wants to see each employee's average UPH over a rolling three-workday period, including the current workday and the two immediately preceding recorded workdays.

## 2. Question

**Requirements:**
Write a SQL query that returns:

- employeeId
- employeeName
- workDate
- UPH
- The average UPH for the current workday and the two preceding recorded workdays, named `3_day_avg_UPH`.

Additional requirements:
- Calculate the average separately for each employee.
- Include the current workday in the calculation.
- If fewer than two previous records exist, calculate using the available records, including the current one.
- Sort the results by employeeId and workDate.

**Table name:** `employee_daily_productivity`

| employeeId | employeeName | workDate | UPH |
|---:|---|---|---:|
| 101 | John | 2026-12-26 | 40 |
| 101 | John | 2026-12-27 | 45 |
| 101 | John | 2026-12-28 | 52 |
| 101 | John | 2026-12-29 | 48 |
| 102 | Mary | 2026-12-26 | 55 |
| 102 | Mary | 2026-12-27 | 60 |
| 102 | Mary | 2026-12-28 | 55 |
| 102 | Mary | 2026-12-29 | 65 |
| 103 | David | 2026-12-26 | 35 |
| 103 | David | 2026-12-27 | 42 |
| 103 | David | 2026-12-28 | 40 |
| 103 | David | 2026-12-29 | 46 |

## 3. SQL Solution
```sql
SELECT
    employeeId,
    employeeName,
    workDate,
    UPH,
    AVG(UPH) OVER (
        PARTITION BY employeeId
        ORDER BY workDate
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS [3_day_avg_UPH]
FROM employee_daily_productivity
ORDER BY employeeId, workDate;
```

## 4. Explanation
- `PARTITION BY employeeId` separates the calculations for each employee.
- `ORDER BY workDate` determines the order of records used in the calculation.
- `ROWS BETWEEN 2 PRECEDING AND CURRENT ROW` includes the current record and up to two preceding records.
- `AVG(UPH)` calculates the average UPH over those records.
- At the beginning of each employee's records, SQL Server uses only the available rows.

## 5. Expected Result

| employeeId | employeeName | workDate | UPH | 3_day_avg_UPH |
|---:|---|---|---:|---:|
| 101 | John | 2026-12-26 | 40 | 40.00 |
| 101 | John | 2026-12-27 | 45 | 42.50 |
| 101 | John | 2026-12-28 | 52 | 45.67 |
| 101 | John | 2026-12-29 | 48 | 48.33 |
| 102 | Mary | 2026-12-26 | 55 | 55.00 |
| 102 | Mary | 2026-12-27 | 60 | 57.50 |
| 102 | Mary | 2026-12-28 | 55 | 56.67 |
| 102 | Mary | 2026-12-29 | 65 | 60.00 |
| 103 | David | 2026-12-26 | 35 | 35.00 |
| 103 | David | 2026-12-27 | 42 | 38.50 |
| 103 | David | 2026-12-28 | 40 | 39.00 |
| 103 | David | 2026-12-29 | 46 | 42.67 |

## 6. Key Learning
- A moving average can include the current record and previous records.
- `2 PRECEDING AND CURRENT ROW` represents up to three records.
- `3 PRECEDING AND CURRENT ROW` represents up to four records.
- Window frames control how many rows are included in a window calculation.
- Window functions preserve individual employee records instead of grouping them into one row.
