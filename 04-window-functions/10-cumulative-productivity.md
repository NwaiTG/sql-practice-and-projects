# Exercise 10: Calculating Cumulative Productivity Using a Window Frame

## 1. Business Scenario
A warehouse manager wants to monitor how an employee's productivity accumulates over several workdays. The manager needs to see each employee's daily UPH alongside the cumulative total of their UPH from their first recorded workday through the current workday.

## 2. Question

**Requirements:**
1. Display employeeId, employeeName, workDate, and UPH.
2. Calculate the cumulative UPH for each employee, starting from their first recorded workday.
3. Name the calculated column cumulative_UPH.
4. Calculate separately for each employee.
5. Sort the results by employeeId and workDate.

**Source Table:** employee_daily_productivity

| employeeId | employeeName | workDate | UPH |
|---:|---|---|---:|
| 101 | John | 2026-12-27 | 45 |
| 101 | John | 2026-12-28 | 52 |
| 101 | John | 2026-12-29 | 48 |
| 102 | Mary | 2026-12-27 | 60 |
| 102 | Mary | 2026-12-28 | 55 |
| 102 | Mary | 2026-12-29 | 65 |
| 103 | David | 2026-12-27 | 35 |
| 103 | David | 2026-12-28 | 42 |
| 103 | David | 2026-12-29 | 40 |

## 3. SQL Solution
```sql
SELECT
    employeeId,
    employeeName,
    workDate,
    UPH,
    SUM(UPH) OVER (
        PARTITION BY employeeId
        ORDER BY workDate
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_UPH
FROM employee_daily_productivity
ORDER BY employeeId, workDate;
```

## 4. Explanation
- Use SUM() window function to retrieve accumulated UPH.
- Use Partition BY to separate recorded by each employeeId.
- Use window frame ROWS BEWTEEN UNBOUNDED PRECEDING AND CURRENT ROW to retrieve accumulated UPH between current row and the started row.

## 5. Expected Result

| employeeId | employeeName | workDate | UPH | cumulative_UPH |
|---:|---|---|---:|---:|
| 101 | John | 2026-12-27 | 45 | 45 |
| 101 | John | 2026-12-28 | 52 | 97 |
| 101 | John | 2026-12-29 | 48 | 145 |
| 102 | Mary | 2026-12-27 | 60 | 60 |
| 102 | Mary | 2026-12-28 | 55 | 115 |
| 102 | Mary | 2026-12-29 | 65 | 180 |
| 103 | David | 2026-12-27 | 35 | 35 |
| 103 | David | 2026-12-28 | 42 | 77 |
| 103 | David | 2026-12-29 | 40 | 117 |

## 6. Key Learning
A running total can be calculated using SUM() with PARTITION BY, ORDER BY, and a window frame.
