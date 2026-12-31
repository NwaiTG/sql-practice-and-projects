
# Question 08: Identifying Employees Who Improved Their Productivity

## Business Scenario

The warehouse operations manager wants to identify employees whose productivity improved compared with their previous recorded workday and whose current UPH is also above the warehouse average.

## Requirements

Write a SQL query that returns:

- employeeId
- employeeName
- workDate
- UPH
- previous_workday_UPH
- warehouse_avg_UPH
- UPH_change

Additional requirements:

1. Compare each employee's UPH with their previous recorded workday.
2. Calculate the overall warehouse average UPH.
3. Return only employees whose current UPH is higher than their previous recorded workday.
4. Their current UPH must also be higher than the warehouse average.
5. Exclude each employee's first recorded workday.
6. Sort by employeeId and workDate.

## Source Table

**Table:** `employee_daily_productivity`

| employeeId | employeeName | workDate | UPH |
|---:|---|---|---:|
| 101 | John | 2026-12-26 | 40 |
| 101 | John | 2026-12-27 | 55 |
| 101 | John | 2026-12-28 | 60 |
| 102 | Mary | 2026-12-26 | 50 |
| 102 | Mary | 2026-12-27 | 45 |
| 102 | Mary | 2026-12-28 | 65 |
| 103 | David | 2026-12-26 | 35 |
| 103 | David | 2026-12-27 | 50 |
| 103 | David | 2026-12-28 | 45 |
| 104 | Sarah | 2026-12-26 | 60 |
| 104 | Sarah | 2026-12-27 | 55 |
| 104 | Sarah | 2026-12-28 | 70 |

## SQL Solution

```sql
WITH productivity AS
(
    SELECT
        employeeId,
        employeeName,
        workDate,
        UPH,
        LAG(UPH) OVER (
            PARTITION BY employeeId
            ORDER BY workDate
        ) AS previous_workday_UPH,
        AVG(UPH) OVER () AS warehouse_avg_UPH,
        UPH - LAG(UPH) OVER (
            PARTITION BY employeeId
            ORDER BY workDate
        ) AS UPH_change
    FROM employee_daily_productivity
)
SELECT
    employeeId,
    employeeName,
    workDate,
    UPH,
    previous_workday_UPH,
    warehouse_avg_UPH,
    UPH_change
FROM productivity
WHERE previous_workday_UPH IS NOT NULL
    AND UPH > previous_workday_UPH
    AND UPH > warehouse_avg_UPH
ORDER BY employeeId, workDate;
```

## Expected Result

**Warehouse average UPH: 52.50**

| employeeId | employeeName | workDate | UPH | previous_workday_UPH | warehouse_avg_UPH | UPH_change |
|---:|---|---|---:|---:|---:|---:|
| 101 | John | 2026-12-28 | 60 | 55 | 52.50 | 5 |
| 102 | Mary | 2026-12-28 | 65 | 45 | 52.50 | 20 |
| 104 | Sarah | 2026-12-28 | 70 | 55 | 52.50 | 15 |

## Explanation

1. `LAG(UPH)` retrieves the previous recorded workday's UPH for each employee.
2. `PARTITION BY employeeId` ensures that each employee has an independent sequence.
3. `ORDER BY workDate` establishes the chronological order for comparing productivity.
4. `AVG(UPH) OVER()` calculates the average UPH across the entire warehouse.
5. The CTE calculates the previous UPH, warehouse average, and productivity change.
6. The outer query filters employees who:
   - Have a previous recorded workday.
   - Improved their productivity.
   - Have current UPH above the warehouse average.

## Key Learning

- `PARTITION BY` separates window calculations into independent employee groups.
- `ORDER BY` inside `OVER()` determines the sequence used by `LAG()`.
- `OVER()` without `PARTITION BY` calculates across the entire result set.
- A CTE allows calculated window-function results to be filtered in the outer query.
- Multiple window calculations can be combined in one query to solve a business problem.
