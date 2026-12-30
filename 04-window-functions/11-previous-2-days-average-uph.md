# Exercise 11: Calculating Average Productivity from the Previous Two Workdays

## 1. Business Scenario
A warehouse manager wants to monitor employee productivity trends. The manager needs to compare each employee's current daily UPH with the average UPH from their previous two recorded workdays.

## 2. Question

**Requirements:**

1. Display employeeId, employeeName, workDate, and UPH.
2. Calculate the average UPH from the previous two recorded workdays for each employee.
3. Name the calculated column previous_2_days_avg_UPH.
4. Calculate separately for each employee.
5. If an employee does not have two previous workday records, return the average of the available previous records. If there are no previous records, return NULL.
6. Sort the results by employeeId and workDate.
   
**Source Table:** employee_daily_productivity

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
        ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING
    ) AS previous_2_days_avg_UPH
FROM employee_daily_productivity
ORDER BY employeeId, workDate;
```

## 4. Explanation- AVG(UPH): Calculates the average productivity.
- PARTITION BY employeeId: Separates calculations for each employee.
- ORDER BY workDate: Establishes chronological order.
- 2 PRECEDING: Includes the row two positions before the current row.
- 1 PRECEDING: Includes the row immediately before the current row.
- The current row is excluded from the calculation.
- If no previous records exist, the result is NULL.
- If only one previous record exists, the average uses that available record.

## 5. Expected Result

| employeeId | employeeName | workDate | UPH | previous_2_days_avg_UPH |
|---:|---|---|---:|---:|
| 101 | John | 2026-12-26 | 40 | NULL |
| 101 | John | 2026-12-27 | 45 | 40.00 |
| 101 | John | 2026-12-28 | 52 | 42.50 |
| 101 | John | 2026-12-29 | 48 | 48.50 |
| 102 | Mary | 2026-12-26 | 55 | NULL |
| 102 | Mary | 2026-12-27 | 60 | 55.00 |
| 102 | Mary | 2026-12-28 | 55 | 57.50 |
| 102 | Mary | 2026-12-29 | 65 | 57.50 |
| 103 | David | 2026-12-26 | 35 | NULL |
| 103 | David | 2026-12-27 | 42 | 35.00 |
| 103 | David | 2026-12-28 | 40 | 38.50 |
| 103 | David | 2026-12-29 | 46 | 41.00 |

## 6. Key Learning
1. Window frames: Control which rows are included in a window calculation.
2. PRECEDING: Refers to rows before the current row.
3. Exclude current row: ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING calculates using the previous two rows only.
4. PARTITION BY: Keeps calculations independent for each employee.
5. Handling available rows: AVG() calculates using available non-NULL values. If there are no rows in the frame, the result is NULL.
**Main takeaway:** Window frames allow us to calculate averages over a specific number of preceding or following rows without losing individual employee records.
