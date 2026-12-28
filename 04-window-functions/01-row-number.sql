# Exercise 01: ROW_NUMBER()

## 1. Business Scenario

An Amazon warehouse manager wants to review employee productivity based on Units Per Hour (UPH).

The manager needs to assign a unique sequence number to every employee, starting with the employee who has the highest UPH.

## 2. Question

Write a SQL query to display:

- employeeId
- employeeName
- UPH
- row_num

Requirements:

- The employee with the highest UPH should receive row number 1.
- Every employee must receive a unique row number, even when multiple employees have the same UPH.

## 3. SQL Solution

```sql
SELECT
    employeeId,
    employeeName,
    UPH,
    ROW_NUMBER() OVER (
        ORDER BY UPH DESC, employeeId
    ) AS row_num
FROM employees;
```

## 4. Explanation

- `ROW_NUMBER()` assigns a unique sequential number to each row.
- `ORDER BY UPH DESC` sorts employees from highest to lowest productivity.
- `employeeId` provides a consistent tie-breaker when employees have the same UPH.

## Key Learning

Unlike `RANK()` and `DENSE_RANK()`, `ROW_NUMBER()` assigns a different number to every row, even when the ordering values are identical.
