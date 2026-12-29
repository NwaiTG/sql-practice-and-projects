# Exercise [03]: dense_rank()
Rank the data without gaps when they sahre same value.

## 1. Business Scenario
An Amazon warehouse manager wants to evaluate employee productivity across different departments.

Each department has several employees. The manager wants to identify how each employee performs compared with other employees in the same department.

| employeeId | employeeName | department | UPH |
|---|---|---|---:|
| 101 | John | Packing | 45 |
| 102 | Mary | Packing | 60 |
| 103 | David | Packing | 35 |
| 104 | Sarah | Stowing | 60 |
| 105 | Peter | Stowing | 50 |
| 106 | Linda | Stowing | 40 |
| 107 | James | Picking | 55 |
| 108 | Anna | Picking | 55 |
| 109 | Mark | Picking | 40 |

## 2. Question
**Requirements:**
1. Display employeeId, employeeName, department, UPH, and rank_num.
2. Rank employees based on UPH, from highest to lowest.
3. Ranking must restart from 1 for each department.
4. Employees with the same UPH within the same department must receive the same rank.
5. Ranking should not contain gaps.

## 3. SQL Solution
```sql
SELECT
    employeeId,
    employeeName,
    department,
    UPH,
    DENSE_RANK() OVER (
        PARTITION BY department
        ORDER BY UPH DESC
    ) AS rank_num
FROM employees;
```

## 4. Explanation
- The requirement is to rank employees within each department, starting from 1, without gaps.
- DENSE_RANK() assigns the same rank to employees with the same UPH and does not leave gaps between ranks.
- PARTITION BY separates employees into departments, so the ranking restarts for each department.

## 5. Expected Result
| employeeId | employeeName | department | UPH | rank_num |
|---|---|---|---:|---:|
| 102 | Mary | Packing | 60 | 1 |
| 101 | John | Packing | 45 | 2 |
| 103 | David | Packing | 35 | 3 |
| 104 | Sarah | Stowing | 60 | 1 |
| 105 | Peter | Stowing | 50 | 2 |
| 106 | Linda | Stowing | 40 | 3 |
| 107 | James | Picking | 55 | 1 |
| 108 | Anna | Picking | 55 | 1 |
| 109 | Mark | Picking | 40 | 2 |

## 6. Key Learning
- PARTITION BY divides rows into groups for window function calculations.
- It is similar to GROUP BY because both organize rows into groups.
- However, GROUP BY combines rows into summary results, while PARTITION BY keeps individual rows and adds calculations to each row.
