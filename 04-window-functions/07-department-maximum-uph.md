# Exercise 07: Finding the Highest Productivity in Each Department Using MAX()

## 1. Business Scenario
An Amazon warehouse manager wants to compare each employee's daily productivity with the highest productivity achieved by anyone in the same department.

The manager wants to identify how far each employee's UPH is below the department's highest UPH.

Source table: employee_productivity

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

## 2. Question
Write a query that displays:
1. employeeId
2. employeeName
3. department
4. UPH
5. The highest UPH in the employee's department (department_max_UPH)
6. The difference between the department's highest UPH and the employee's UPH (gap_from_max)

**Requirements:**
- Calculate the highest UPH separately for each department.
- Keep every employee in the result.
- Do not use GROUP BY to summarize the departments.

## 3. SQL Solution
```sql
SELECT
    employeeId,
    employeeName,
    department,
    UPH,
    MAX(UPH) OVER(PARTITION BY department) AS department_max_UPH,
    MAX(UPH) OVER(PARTITION BY department) - UPH AS gap_from_max
FROM employee_productivity
ORDER BY department, employeeId;
```

## 4. Explanation
- Use MAX() window function to retrieve max UPH value of each employee without collapse individual employee record.
- Use PARTITION() to separate employee record by each department.
- Subtract each employee UPH from max UPH of department to calculate the gap.

## 5. Expected Result
| employeeId | employeeName | department | UPH | department_max_UPH | gap_from_max |
|---:|---|---|---:|---:|---:|
| 107 | James | Picking | 55 | 55 | 0 |
| 108 | Anna | Picking | 45 | 55 | 10 |
| 109 | Mark | Picking | 35 | 55 | 20 |
| 101 | John | Packing | 45 | 60 | 15 |
| 102 | Mary | Packing | 60 | 60 | 0 |
| 103 | David | Packing | 35 | 60 | 25 |
| 104 | Sarah | Stowing | 60 | 60 | 0 |
| 105 | Peter | Stowing | 50 | 60 | 10 |
| 106 | Linda | Stowing | 40 | 60 | 20 |

## 6. Key Learning
- MAX() to retrieve maximum value of the record.
