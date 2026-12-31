
# Question 09: Identifying Employees With Consecutive Productivity Declines

## Business Scenario

The warehouse operations manager wants to identify employees whose UPH has decreased for two consecutive recorded workdays.

For example:

- Day 1: 60 UPH
- Day 2: 50 UPH
- Day 3: 40 UPH

This employee has two consecutive productivity declines.

## Requirements

Write a SQL query that returns:

- employeeId
- employeeName
- workDate
- UPH
- previous_workday_UPH
- two_workdays_ago_UPH

Additional requirements:

1. Compare each employee's UPH with their previous recorded workday.
2. Retrieve their UPH from two recorded workdays earlier.
3. Return only records where current UPH is lower than previous UPH.
4. The previous UPH must also be lower than the UPH from two workdays earlier.
5. Exclude records that do not have two previous recorded workdays.
6. Sort by employeeId and workDate.

## Source Table

**Table:** `employee_daily_productivity`

| employeeId | employeeName | workDate | UPH |
|---:|---|---|---:|
| 101 | John | 2026-12-26 | 60 |
| 101 | John | 2026-12-27 | 50 |
| 101 | John | 2026-12-28 | 40 |
| 101 | John | 2026-12-29 | 45 |
| 102 | Mary | 2026-12-26 | 55 |
| 102 | Mary | 2026-12-27 | 50 |
| 102 | Mary | 2026-12-28 | 45 |
| 102 | Mary | 2026-12-29 | 40 |
| 103 | David | 2026-12-26 | 40 |
| 103 | David | 2026-12-27 | 45 |
| 103 | David | 2026-12-28 | 35 |
| 103 | David | 2026-12-29 | 30 |
| 104 | Sarah | 2026-12-26 | 70 |
| 104 | Sarah | 2026-12-27 | 65 |

## SQL Solution

```sql
WITH UPH_data AS
(
    SELECT
        employeeId,
        employeeName,
        workDate,
        UPH,
        LAG(UPH, 1) OVER (
            PARTITION BY employeeId
            ORDER BY workDate
        ) AS previous_workday_UPH,
        LAG(UPH, 2) OVER (
            PARTITION BY employeeId
            ORDER BY workDate
        ) AS two_workdays_ago_UPH
    FROM employee_daily_productivity
)
SELECT
    employeeId,
    employeeName,
    workDate,
    UPH,
    previous_workday_UPH,
    two_workdays_ago_UPH
FROM UPH_data
WHERE UPH < previous_workday_UPH
    AND previous_workday_UPH < two_workdays_ago_UPH
    AND two_workdays_ago_UPH IS NOT NULL
ORDER BY employeeId, workDate;
```

## Expected Result

| employeeId | employeeName | workDate | UPH | previous_workday_UPH | two_workdays_ago_UPH |
|---:|---|---|---:|---:|---:|
| 101 | John | 2026-12-28 | 40 | 50 | 60 |
| 102 | Mary | 2026-12-28 | 45 | 50 | 55 |
| 102 | Mary | 2026-12-29 | 40 | 45 | 50 |
| 103 | David | 2026-12-29 | 30 | 35 | 45 |

## Explanation

1. `LAG(UPH, 1)` retrieves the previous recorded workday's UPH.
2. `LAG(UPH, 2)` retrieves the UPH from two recorded workdays earlier.
3. `PARTITION BY employeeId` ensures each employee has an independent sequence.
4. `ORDER BY workDate` establishes the chronological order.
5. The CTE calculates the two previous UPH values for every employee.
6. The outer query filters records where:
   - Current UPH is lower than previous UPH.
   - Previous UPH is lower than UPH from two workdays earlier.
   - Two previous recorded workdays exist.

## Key Learning

- `LAG()` can retrieve values from multiple previous rows by specifying an offset.
- `PARTITION BY` separates calculations by employee.
- Comparing three consecutive values helps identify consecutive productivity declines.
- Checking `two_workdays_ago_UPH IS NOT NULL` directly verifies that sufficient historical records exist.
- A CTE makes it easier to filter calculated window-function results.
