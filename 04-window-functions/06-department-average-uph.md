# Exercise 06: Calculating Department Average Productivity Using AVG()

## 1. Business Scenario
An Amazon warehouse manager wants to evaluate each employee's daily productivity against the average productivity of their department.

The goal is to identify which employees are performing above or below their department's average UPH.

Source table: employee_productivity
| employeeId | employeeName | department | UPH |
|---|---|---|---:|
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

**Requirements:**
Write a query that displays:
1. employeeId
2. employeeName
3. department
4. UPH
5. The average UPH of the employee's department (department_avg_UPH)
6. The difference between the employee's UPH and their department's average (difference_from_avg)

## 3. SQL Solution
```sql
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
    ) AS difference_from_avg
FROM employee_productivity
ORDER BY department, employeeId;
```

## 4. Explanation
- Use avg(UPH) along with partition by department to retrieve the average of UPH for each department
- Subtract avg UPH from UPH of employee to calculate the difference from average.

## 5. Expected Result
| employeeId | employeeName | department | UPH | department_avg_UPH | difference_from_avg |
|---|---|---|---:|---:|---:|
| 107 | James | Picking | 55 | 45 | 10 |
| 108 | Anna | Picking | 45 | 45 | 0 |
| 109 | Mark | Picking | 35 | 45 | -10 |
| 101 | John | Packing | 45 | 46.6667 | -1.6667 |
| 102 | Mary | Packing | 60 | 46.6667 | 13.3333 |
| 103 | David | Packing | 35 | 46.6667 | -11.6667 |
| 104 | Sarah | Stowing | 60 | 50 | 10 |
| 105 | Peter | Stowing | 50 | 50 | 0 |
| 106 | Linda | Stowing | 40 | 50 | -10 |

## 6. Key Learning
- ACG(UPH) to get average of UPH for each department.
- PARTITION to separate the record by each department.
