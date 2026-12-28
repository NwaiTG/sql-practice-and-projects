# Exercise 02: rank()

## 1. Business Scenario
A warehouse manager wants to rank employees based on their UPH, from highest to lowest.

Use the same Employees table:
| employeeId | employeeName | UPH |
| ---------- | ------------ | --- |
| 101        | John         | 45  |
| 102        | Mary         | 60  |
| 103        | David        | 35  |
| 104        | Sarah        | 60  |
| 105        | Peter        | 50  |
| 106        | Linda        | 40  |

## 2. Question
Write a SQL query to display:
- employeeId
- employeeName
- UPH
- rank_num

**Requirements:**
1. The highest UPH receives rank 1.
2. Employees with the same UPH must receive the same rank.
3. The next rank should follow standard ranking rules.

## 3. SQL Solution
```sql
SELECT
    employeeId,
    employeeName,
    UPH,
    RANK() OVER(ORDER BY UPH DESC) AS rank_num
FROM employees;
```

## 4. Explanation
- The manager wants to know the rank of the employee based on UPH. So, used rank window function.
- RANK() assigns the same rank to rows with equal ordering values.
- ORDER BY UPH DESC sorts employees from highest to lowest productivity.
- When two employees share the same rank, the next rank is skipped.

## 5. Expected Result
| employeeName | UPH | rank_num |
|---|---:|---:|
| Mary | 60 | 1 |
| Sarah | 60 | 1 |
| Peter | 50 | 3 |
| John | 45 | 4 |
| Linda | 40 | 5 |
| David | 35 | 6 |

## 6. Key Learning
The main difference between `ROW_NUMBER()` and `RANK()` is how they handle ties.
- `ROW_NUMBER()` assigns a unique number to every row.
- `RANK()` assigns the same rank to ties rows and leaves gaps in the ranking sequence.
