
# Question 01: Department Productivity Ranking

## 1. Business Scenario

The warehouse manager wants to identify the productivity ranking of employees within each department.

Employees with the same UPH should receive the same ranking, and the next rank should have a gap.

## 2. Requirements

- Return employeeId, employeeName, department, and UPH.
- Rank employees separately within each department.
- Highest UPH receives the first rank.
- Employees with the same UPH receive the same rank.
- Leave a gap after tied rankings.
- Sort by department and productivity rank.

## 3. Source Table

Table: employee_productivity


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
    RANK() OVER (
        PARTITION BY department
        ORDER BY UPH DESC
    ) AS productivity_rank
FROM employee_productivity
ORDER BY department, productivity_rank;
```

## 5. Expected Result


## 5. Expected Result

| employeeId | employeeName | department | UPH | productivity_rank |
|---:|---|---|---:|---:|
| 107 | James | Picking | 55 | 1 |
| 108 | Anna | Picking | 45 | 2 |
| 109 | Mark | Picking | 35 | 3 |
| 102 | Mary | Packing | 60 | 1 |
| 101 | John | Packing | 45 | 2 |
| 103 | David | Packing | 35 | 3 |
| 104 | Sarah | Stowing | 60 | 1 |
| 105 | Peter | Stowing | 50 | 2 |
| 106 | Linda | Stowing | 40 | 3 |


## 6. Explanation

- PARTITION BY separates employees by department.
- ORDER BY UPH DESC ranks employees from highest to lowest.
- RANK() assigns the same rank to tied values and leaves gaps afterward.

## 7. Assessment Result

- Score: 9/10
- Status: Completed
- Mistake: RANK() should not contain a column argument.
- Key Learning: The sorting column belongs inside the OVER clause.
