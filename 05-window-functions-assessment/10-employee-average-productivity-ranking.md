
# Question 10: Identifying Employees With Above-Average Productivity and Ranking Them Within Their Departments

## Business Scenario

The warehouse manager wants a performance report identifying employees whose average UPH over their recorded workdays is higher than the warehouse-wide average employee productivity.

The manager also wants to see how these employees rank within their departments based on their average UPH.

## Requirements

Write a SQL query that returns:

- employeeId
- employeeName
- department
- average_employee_UPH
- warehouse_average_UPH
- department_rank

Additional requirements:

1. Calculate each employee's average UPH across all recorded workdays.
2. Calculate the warehouse average UPH across all recorded workdays.
3. Include only employees whose average UPH is higher than the warehouse average.
4. Rank the qualifying employees within their department, with the highest average UPH ranked first.
5. If employees have the same average UPH, they should receive the same rank, with a gap after tied ranks.
6. Sort by department and department rank.

## Source Table

**Table:** `employee_daily_productivity`

| employeeId | employeeName | department | workDate | UPH |
|---:|---|---|---|---:|
| 101 | John | Packing | 2026-12-26 | 40 |
| 101 | John | Packing | 2026-12-27 | 60 |
| 101 | John | Packing | 2026-12-28 | 50 |
| 102 | Mary | Packing | 2026-12-26 | 70 |
| 102 | Mary | Packing | 2026-12-27 | 65 |
| 102 | Mary | Packing | 2026-12-28 | 75 |
| 103 | David | Packing | 2026-12-26 | 35 |
| 103 | David | Packing | 2026-12-27 | 40 |
| 103 | David | Packing | 2026-12-28 | 45 |
| 104 | Sarah | Stowing | 2026-12-26 | 55 |
| 104 | Sarah | Stowing | 2026-12-27 | 65 |
| 104 | Sarah | Stowing | 2026-12-28 | 60 |
| 105 | Peter | Stowing | 2026-12-26 | 70 |
| 105 | Peter | Stowing | 2026-12-27 | 70 |
| 105 | Peter | Stowing | 2026-12-28 | 70 |
| 106 | Linda | Stowing | 2026-12-26 | 40 |
| 106 | Linda | Stowing | 2026-12-27 | 45 |
| 106 | Linda | 2026-12-28 | 50 |

## SQL Solution

```sql
WITH employee_avg AS
(
    SELECT
        employeeId,
        employeeName,
        department,
        AVG(CAST(UPH AS DECIMAL(10,2))) AS average_employee_UPH
    FROM employee_daily_productivity
    GROUP BY
        employeeId,
        employeeName,
        department
),
warehouse_avg AS
(
    SELECT
        AVG(CAST(UPH AS DECIMAL(10,2))) AS warehouse_average_UPH
    FROM employee_daily_productivity
),
qualifying_employees AS
(
    SELECT
        e.employeeId,
        e.employeeName,
        e.department,
        e.average_employee_UPH,
        w.warehouse_average_UPH
    FROM employee_avg e
    CROSS JOIN warehouse_avg w
    WHERE e.average_employee_UPH > w.warehouse_average_UPH
)
SELECT
    employeeId,
    employeeName,
    department,
    average_employee_UPH,
    warehouse_average_UPH,
    RANK() OVER (
        PARTITION BY department
        ORDER BY average_employee_UPH DESC
    ) AS department_rank
FROM qualifying_employees
ORDER BY department, department_rank;
```

## Expected Result

**Warehouse average UPH: 55.83**

| employeeId | employeeName | department | average_employee_UPH | warehouse_average_UPH | department_rank |
|---:|---|---|---:|---:|---:|
| 102 | Mary | Packing | 70.00 | 55.83 | 1 |
| 105 | Peter | Stowing | 70.00 | 55.83 | 1 |
| 104 | Sarah | Stowing | 60.00 | 55.83 | 2 |

## Explanation

### 1. Employee Average

The `employee_avg` CTE uses `GROUP BY` to calculate the average UPH for each employee.

Each employee appears only once in the result.

### 2. Warehouse Average

The `warehouse_avg` CTE calculates the overall average UPH across all recorded workdays.

### 3. Filter Qualifying Employees

The `qualifying_employees` CTE uses `CROSS JOIN` to make the warehouse average available to every employee.

It filters employees whose average UPH is higher than the warehouse average.

### 4. Department Ranking

`RANK()` ranks qualifying employees within each department.

- `PARTITION BY department` separates the ranking by department.
- `ORDER BY average_employee_UPH DESC` ranks the highest average first.
- Employees with equal average UPH receive the same rank, with a gap after tied ranks.

## Key Learning

- `GROUP BY` aggregates records and reduces the number of rows.
- Window functions calculate values while preserving individual rows.
- `AVG()` can calculate averages at different levels, such as employee and warehouse.
- CTEs help organize complex SQL queries into logical steps.
- `CROSS JOIN` can combine a single-row aggregate result with multiple employee records.
- `RANK()` can rank employees within each department.
- Multiple SQL techniques can be combined to solve a realistic business reporting problem.
