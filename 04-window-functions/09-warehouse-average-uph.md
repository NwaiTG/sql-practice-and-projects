# Exercise 09: Calculating Warehouse Average Productivity

## 1. Business Scenario
An Amazon warehouse manager wants to compare each employee's UPH with the average productivity of the entire warehouse, regardless of department.

The manager wants to identify which employees are performing above or below the warehouse-wide average.

## 2. Question

**Requirements:**
1. Display employeeId, employeeName, department, and UPH.
2. Calculate the average UPH across all employees as warehouse_avg_UPH.
3. Calculate the difference between each employee's UPH and the warehouse average as difference_from_warehouse_avg.
4. Keep all employee records.
5. Sort the results by department and employeeId.
   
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
	avg(UPH) over() as warehouse_avg_UPH,
	UPH - avg(UPH) over() as difference_from_warehouse_avg
from employee_productivity
order by department, employeeId
```

## 4. Explanation
- Use avg() window function the retrieve the average value based on the whole warehouse.

## 5. Expected Result
| employeeId | employeeName | department | UPH | warehouse_avg_UPH | difference_from_warehouse_avg |
|---:|---|---|---:|---:|---:|
| 107 | James | Picking | 55 | 47.22 | 7.78 |
| 108 | Anna | Picking | 45 | 47.22 | -2.22 |
| 109 | Mark | Picking | 35 | 47.22 | -12.22 |
| 101 | John | Packing | 45 | 47.22 | -2.22 |
| 102 | Mary | Packing | 60 | 47.22 | 12.78 |
| 103 | David | Packing | 35 | 47.22 | -12.22 |
| 104 | Sarah | Stowing | 60 | 47.22 | 12.78 |
| 105 | Peter | Stowing | 50 | 47.22 | 2.78 |
| 106 | Linda | Stowing | 40 | 47.22 | -7.22 |

## 6. Key Learning
