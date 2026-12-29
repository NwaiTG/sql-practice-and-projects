# Exercise 04: Comparing Daily Productivity Using LAG()

## 1. Business Scenario
An Amazon warehouse manager wants to monitor employee productivity over two consecutive workdays.

The manager wants to identify how each employee's productivity has changed compared with their previous workday.

| employeeId | employeeName | workDate | UPH |
|---|---|---|---:|
| 101 | John | 2026-12-27 | 45 |
| 101 | John | 2026-12-28 | 52 |
| 102 | Mary | 2026-12-27 | 60 |
| 102 | Mary | 2026-12-28 | 55 |
| 103 | David | 2026-12-27 | 35 |
| 103 | David | 2026-12-28 | 42 |
| 104 | Sarah | 2026-12-27 | 50 |
| 104 | Sarah | 2026-12-28 | 50 |

## 2. Question

**Requirements:**
1. employeeId
2. employeeName
3. workDate
4. UPH
5. The employee's UPH from the previous workday (previous_UPH)
6. The difference between the current day's UPH and the previous workday's UPH (UPH_change)

## 3. SQL Solution
```sql
SELECT
    employeeId,
    employeeName,
    workDate,
    UPH,
    LAG(UPH, 1) OVER (
        PARTITION BY employeeId
        ORDER BY workDate
    ) AS previous_UPH,
    UPH - LAG(UPH, 1) OVER (
        PARTITION BY employeeId
        ORDER BY workDate
    ) AS UPH_change
FROM employee_daily_productivity
ORDER BY employeeId, workDate;
```

## 4. Explanation- Use LAG() to retrieve the previous workday's UPH for each employee.
- Use PARTITION BY employeeId to separate the records by employee and ORDER BY workDate to establish the chronological order.
- Subtract previous_UPH from the current UPH to calculate the productivity change.
- Use ORDER BY employeeId and workDate at the end of the query to display the results in the required order.
  
## 5. Expected Result
| employeeId | employeeName | workDate | UPH | previous_UPH | UPH_change |
|---|---|---|---:|---:|---:|
| 101 | John | 2026-12-27 | 45 | NULL | NULL |
| 101 | John | 2026-12-28 | 52 | 45 | 7 |
| 102 | Mary | 2026-12-27 | 60 | NULL | NULL |
| 102 | Mary | 2026-12-28 | 55 | 60 | -5 |
| 103 | David | 2026-12-27 | 35 | NULL | NULL |
| 103 | David | 2026-12-28 | 42 | 35 | 7 |
| 104 | Sarah | 2026-12-27 | 50 | NULL | NULL |
| 104 | Sarah | 2026-12-28 | 50 | 50 | 0 |

## 6. Key Learning
- LAG() retrieves a value from a previous row within a specified window.
- LEAD() retrieves a value from a following row within a specified window.
- PARTITION BY separates records into groups, allowing calculations to be performed independently within each group.
- ORDER BY inside OVER() determines the sequence of rows used by the window function.
