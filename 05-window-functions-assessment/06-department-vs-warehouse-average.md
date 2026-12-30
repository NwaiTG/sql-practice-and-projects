
# Question 06: Comparing Employee Productivity With Department and Warehouse Performance

## 1. Business Scenario

The warehouse operations manager wants to identify employees whose productivity is higher than their department's average but lower than the warehouse's overall average.

The manager wants to understand which employees perform relatively well within their departments but still have room for improvement compared with the entire warehouse.

## 2. Requirements

Write a SQL query that returns:

- employeeId
- employeeName
- department
- UPH
- department_avg_UPH
- warehouse_avg_UPH

Additional requirements:

- Calculate the average UPH separately for each department.
- Calculate the overall average UPH for the entire warehouse.
- Return employees whose UPH is greater than their department average.
- Return employees whose UPH is lower than the warehouse average.
- Sort by department and UPH in descending order.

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
    warehouse_avg_UPH
FROM (
    SELECT
        employeeId,
        employeeName,
        department,
        UPH,
        AVG(UPH) OVER (
            PARTITION BY department
        ) AS department_avg_UPH,
        AVG(UPH) OVER () AS warehouse_avg_UPH
    FROM employee_productivity
) AS productivity
WHERE UPH > department_avg_UPH
    AND UPH < warehouse_avg_UPH
ORDER BY department, UPH DESC;
```

## 5. Expected Result

**No rows returned.**

The warehouse average is approximately 47.22 UPH.

No employee satisfies both conditions:

- UPH greater than their department average.
- UPH lower than the warehouse average.

For example:
- Anna's UPH equals her department average, so she does not qualify.
- Peter's UPH is higher than the warehouse average, so he does not qualify.

## 6. Explanation

### Department Average

```sql
AVG(UPH) OVER (PARTITION BY department)
```

Calculates the average UPH separately for each department.

### Warehouse Average

```sql
AVG(UPH) OVER ()
```

Calculates the average UPH across the entire warehouse because no partition is specified.

### Subquery

The inner query calculates both averages while preserving individual employee records.

The outer query filters employees using the calculated average values.

### Filtering

```sql
WHERE UPH > department_avg_UPH
    AND UPH < warehouse_avg_UPH
```

Both conditions must be true for an employee to appear in the result.

## 7. Key Learning

- Use `PARTITION BY` to divide rows into groups for separate calculations.
- Use `OVER()` without `PARTITION BY` to calculate across the entire result set.
- Window functions preserve individual rows.
- Multiple window calculations can be used in the same query.
- Use a subquery to filter calculated window-function values.
- Understand the difference between `>` and `>=`, and between `<` and `<=`.

## 8. Assessment

**Score: 10/10**

Skills demonstrated:

- Department-level aggregation.
- Warehouse-level aggregation.
- Multiple window calculations.
- Subquery filtering.
- Combining conditions using `AND`.
- Correct interpretation of strict comparison operators.
