
# Question 03: Identifying Employees Below Department Average

## 1. Business Scenario

The warehouse operations manager wants to identify employees whose productivity is below their department's average UPH.

The goal is to find employees who may need additional support or productivity improvement.

## 2. Requirements

Write a SQL query that returns:

- employeeId
- employeeName
- department
- UPH
- department_avg_UPH
- difference_from_department_avg

Additional requirements:

- Calculate the average UPH separately for each department.
- Calculate the difference as employee UPH minus department average UPH.
- Return only employees whose UPH is below their department average.
- Sort by department, then UPH in descending order.

## 3. Source Table

**Table name:** `employee_productivity`

| employeeId | employeeName | department | UPH |
|---:|---|---|---:|
| 101 | John | Packing | 45 |
| 102 | Mary | Packing | 60 |
| 103 | David | Packing | 35 |
| 104 | Sarah | Stowing | 60 |
| 105 | Peter | Stowing | 50 |
| 106 | Linda | Stowing | 40 |
| 107 | James | Picking | 55 |
| 108 | Anna | Picking | 45 |
| 109 | Mark | Picking | 35 |

## 4. SQL Solution

```sql
SELECT
    employeeId,
    employeeName,
    department,
    UPH,
    department_avg_UPH,
    difference_from_department_avg
FROM (
    SELECT
        employeeId,
        employeeName,
        department,
        UPH,
        AVG(UPH) OVER (
            PARTITION BY department
        ) AS department_avg_UPH,
        UPH - AVG(UPH) OVER (
            PARTITION BY department
        ) AS difference_from_department_avg
    FROM employee_productivity
) AS productivity
WHERE difference_from_department_avg < 0
ORDER BY department, UPH DESC;
```

## 5. Expected Result

| employeeId | employeeName | department | UPH | department_avg_UPH | difference_from_department_avg |
|---:|---|---|---:|---:|---:|
| 109 | Mark | Picking | 35 | 45.00 | -10.00 |
| 101 | John | Packing | 45 | 46.67 | -1.67 |
| 103 | David | Packing | 35 | 46.67 | -11.67 |
| 106 | Linda | Stowing | 40 | 50.00 | -10.00 |

## 6. Explanation

- `AVG(UPH) OVER (PARTITION BY department)` calculates the average UPH for each department while preserving individual employee records.
- `UPH - department_avg_UPH` calculates the difference between an employee's UPH and the department average.
- The subquery calculates the window function results first.
- The outer query filters employees whose productivity difference is negative.
- `ORDER BY department, UPH DESC` sorts the final results.

## 7. Key Learning

### Why use a subquery?

Window functions cannot be used directly in the `WHERE` clause in SQL Server because the `WHERE` clause is logically evaluated before window functions are calculated.

A subquery provides an additional query layer:

1. The inner query calculates the window function.
2. The outer query filters the calculated results.

### Derived Table Alias

A subquery in the `FROM` clause must have an alias in SQL Server.

Example:

```sql
FROM (
    SELECT ...
) AS productivity
```

## 8. Assessment

**Score:** 8/10

**What I demonstrated:**

- Correct use of window aggregation.
- Correct use of a subquery.
- Correct calculation of the productivity difference.
- Understanding why window functions cannot be used directly in `WHERE`.

**Areas to improve:**

- Check the direction of comparison operators.
- Remember to provide an alias for a derived table.
