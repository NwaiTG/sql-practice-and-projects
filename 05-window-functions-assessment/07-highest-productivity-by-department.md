
# Question 07: Finding Employees With the Highest Productivity in Each Department

## Business Scenario

The warehouse operations manager wants to identify the employee or employees with the highest Units Per Hour (UPH) in each department.

If multiple employees share the highest UPH in a department, all of them should be included.

## Requirements

Write a SQL query that returns:

- employeeId
- employeeName
- department
- UPH
- department_highest_UPH

Additional requirements:

1. Identify the highest UPH separately for each department.
2. Return only employees whose UPH equals their department's highest UPH.
3. Include all employees if there is a tie.
4. Sort the results by department and employeeName.

## Source Table

**Table:** `employee_productivity`

| employeeId | employeeName | department | UPH |
|---:|---|---|---:|
| 101 | John | Packing | 45 |
| 102 | Mary | Packing | 60 |
| 103 | David | Packing | 60 |
| 104 | Sarah | Stowing | 60 |
| 105 | Peter | Stowing | 50 |
| 106 | Linda | Stowing | 40 |
| 107 | James | Picking | 55 |
| 108 | Anna | Picking | 45 |
| 109 | Mark | Picking | 35 |

## SQL Solution

```sql
SELECT
    employeeId,
    employeeName,
    department,
    UPH,
    department_highest_UPH
FROM (
    SELECT
        employeeId,
        employeeName,
        department,
        UPH,
        MAX(UPH) OVER (
            PARTITION BY department
        ) AS department_highest_UPH
    FROM employee_productivity
) AS productivity
WHERE UPH = department_highest_UPH
ORDER BY department, employeeName;
```

## Expected Result

| employeeId | employeeName | department | UPH | department_highest_UPH |
|---:|---|---|---:|---:|
| 107 | James | Picking | 55 | 55 |
| 102 | Mary | Packing | 60 | 60 |
| 103 | David | Packing | 60 | 60 |
| 104 | Sarah | Stowing | 60 | 60 |

## Explanation

1. `MAX(UPH) OVER (PARTITION BY department)` calculates the highest UPH separately for each department.
2. The window function preserves the original employee rows.
3. The subquery calculates the department's highest UPH for every employee.
4. The outer `WHERE` filters employees whose UPH equals their department's highest UPH.
5. Employees sharing the highest UPH are all included.

## Key Learning

- Window aggregate functions can calculate department-level values without grouping and collapsing employee rows.
- A subquery allows us to filter results calculated by a window function.
- Using equality to compare UPH with the department maximum naturally includes ties.
