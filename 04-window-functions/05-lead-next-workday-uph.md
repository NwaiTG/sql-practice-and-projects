# Exercise 05: Comparing Daily Productivity Using LEAD()

## 1. Business Scenario
An Amazon warehouse manager wants to identify whether employees' productivity is improving or declining over consecutive workdays.

The manager wants to compare each employee's current UPH with their next recorded workday's UPH.

Source table: employee_daily_productivity
| employeeId | employeeName | workDate | UPH |
|---|---|---|---:|
| 101 | John | 2026-12-27 | 45 |
| 101 | John | 2026-12-28 | 52 |
| 101 | John | 2026-12-29 | 48 |
| 102 | Mary | 2026-12-27 | 60 |
| 102 | Mary | 2026-12-28 | 55 |
| 102 | Mary | 2026-12-29 | 65 |
| 103 | David | 2026-12-27 | 35 |
| 103 | David | 2026-12-28 | 42 |
| 103 | David | 2026-12-29 | 40 |

## 2. Question

**Requirements:**
Write a query that displays:
1. employeeId
2. employeeName
3. workDate
4. UPH
5. The employee's UPH from the next recorded workday (next_UPH)
6. The difference between the next workday's UPH and the current day's UPH (UPH_change)

## 3. SQL Solution
```sql
SELECT
    employeeId,
    employeeName,
    workDate,
    UPH,
    LEAD(UPH, 1) OVER (
        PARTITION BY employeeId
        ORDER BY workDate
    ) AS next_UPH,
    LEAD(UPH, 1) OVER (
        PARTITION BY employeeId
        ORDER BY workDate
    ) - UPH AS UPH_change
FROM employee_daily_productivity
ORDER BY employeeId, workDate;
```

## 4. Explanation
- Use LEAD() to retrieve next UPH and partition by to separate record for each employee and order by to establish the order
- Subtract next UPH by current UPH to calculate productive change.
- Lastly, order by employeeId and workDate to display the result in the required order.

## 5. Expected Result
| employeeId | employeeName | workDate | UPH | next_UPH | UPH_change |
|---|---|---|---:|---:|---:|
| 101 | John | 2026-12-27 | 45 | 52 | 7 |
| 101 | John | 2026-12-28 | 52 | 48 | -4 |
| 101 | John | 2026-12-29 | 48 | NULL | NULL |
| 102 | Mary | 2026-12-27 | 60 | 55 | -5 |
| 102 | Mary | 2026-12-28 | 55 | 65 | 10 |
| 102 | Mary | 2026-12-29 | 65 | NULL | NULL |
| 103 | David | 2026-12-27 | 35 | 42 | 7 |
| 103 | David | 2026-12-28 | 42 | 40 | -2 |
| 103 | David | 2026-12-29 | 40 | NULL | NULL |

## 6. Key Learning
- LAG() retrieves a value from a previous row within a specified window.
- LEAD() retrieves a value from a following row within a specified window.
- PARTITION BY separates records into groups, allowing calculations to be performed independently within each group.
- ORDER BY inside OVER() determines the sequence of rows used by the window function.
