# Exercise 08: Finding Minimum and Maximum Productivity in Each Department

## 1. Business Scenario
An Amazon warehouse manager wants to evaluate employee productivity within each department. The manager wants to identify each employee's position relative to the lowest and highest UPH in their department.

## 2. Question

**Requirements:**
1. Display employeeId, employeeName, department, and UPH.
2. Display the lowest UPH in each department as department_min_UPH.
3. Display the highest UPH in each department as department_max_UPH.
4. Calculate the difference between each employee's UPH and the department's lowest UPH as gap_from_min.
5. Keep all employee records.
6. Sort the results by department and employeeId.
   
**Source table:** employee_productivity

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

## 3. SQL Solution
```sql
select
	employeeId,
	employeeName,
	department,
	UPH,
	min(UPH) over(partition by department) as department_min_UPH,
	max(UPH) over(partition by department) as department_max_UPH,
	UPH - min(UPH) over(partition by department) as gap_from_min
from employee_productivity
order by department, employeeId
```

## 4. Explanation- MIN(UPH) to find the lowest productivity in each department.
- MIN(UPH) to find the lowest productivity in each department.
- MAX(UPH) to find the highest productivity in each department.
- PARTITION BY department to calculate the minimum and maximum separately for each department.
- UPH - MIN(UPH) to calculate how far each employee is above the department's lowest UPH.
- Final ORDER BY to arrange the results.

## 5. Expected Result
| employeeId | employeeName | department | UPH | department_min_UPH | department_max_UPH | gap_from_min |
|---:|---|---|---:|---:|---:|---:|
| 107 | James | Picking | 55 | 35 | 55 | 20 |
| 108 | Anna | Picking | 45 | 35 | 55 | 10 |
| 109 | Mark | Picking | 35 | 35 | 55 | 0 |
| 101 | John | Packing | 45 | 35 | 60 | 10 |
| 102 | Mary | Packing | 60 | 35 | 60 | 25 |
| 103 | David | Packing | 35 | 35 | 60 | 0 |
| 104 | Sarah | Stowing | 60 | 40 | 60 | 20 |
| 105 | Peter | Stowing | 50 | 40 | 60 | 10 |
| 106 | Linda | Stowing | 40 | 40 | 60 | 0 |

## 6. Key Learning
- department_min_UPH is the lowest UPH in each department.
- gap_from_min is the difference between an employee's UPH and the lowest UPH in that employee's department.
