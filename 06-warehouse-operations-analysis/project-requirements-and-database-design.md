# Warehouse Operations & Productivity Analysis

## 1. Project Overview

**Project Name:** Warehouse Operations & Productivity Analysis  
**Database:** MySQL 8.0  
**Project Type:** SQL Portfolio Project

This project analyzes warehouse operations and employee productivity using a relational database.

The goal is to provide management with useful information about employee performance, department productivity, attendance patterns, and potential operational issues.

---

## 2. Business Requirements

### 2.1 Business Problem

Warehouse management needs better visibility into employee productivity, department performance, attendance patterns, and operational issues.

Without organized operational data, management may have difficulty identifying productivity changes, comparing department performance, and understanding attendance patterns.

### 2.2 Project Objectives

The project aims to:

1. Measure employee productivity using Units Per Hour (UPH).
2. Evaluate and compare productivity across departments.
3. Identify employees whose productivity is improving or declining.
4. Analyze employee attendance patterns.
5. Identify potential operational issues that may affect productivity.

### 2.3 Project Scope

The analysis will cover:

- Employee productivity and daily performance.
- Department productivity and performance comparisons.
- Employee productivity trends over time.
- Employee attendance patterns.
- The relationship between attendance and productivity.
- Employees and departments that may require further investigation.

### 2.4 Expected Outcomes

Management should be able to:

- Identify employees with high and low productivity.
- Monitor changes in employee productivity.
- Compare productivity across departments.
- Understand employee attendance patterns.
- Identify potential staffing and operational issues.
- Make better operational decisions based on data.

### 2.5 Project Limitations

- The project uses fictional warehouse data.
- Analysis findings are based on the available dataset.
- Relationships between attendance and productivity indicate possible associations, not necessarily direct causation.

---

## 3. Database Design

The database will contain four main tables:

1. `departments`
2. `employees`
3. `daily_productivity`
4. `daily_attendance`

### 3.1 departments

**Purpose:** Store warehouse department information.

| Column | Description | Constraint |
|---|---|---|
| department_id | Unique department identifier | Primary Key, Auto-generated |
| department_name | Department name | Required, Unique |
| description | Department description | |
| created_datetime | Record creation date and time | |
| updated_datetime | Last record update date and time | |

### 3.2 employees

**Purpose:** Store employee information and their assigned departments.

| Column | Description | Constraint |
|---|---|---|
| employee_id | Unique employee identifier | Primary Key |
| employee_name | Employee full name | |
| department_id | Employee's assigned department | Foreign Key |
| hire_date | Employee hiring date | |
| employment_status | Current employment status | Active / Inactive |
| created_datetime | Record creation date and time | |
| updated_datetime | Last record update date and time | |

**Design Decisions:**

- Employment status will have two values: `Active` and `Inactive`.
- Former employees will remain in the employees table.
- Historical productivity and attendance records will be retained.
- Inactive employees will not be moved to a separate table.

### 3.3 daily_productivity

**Purpose:** Store employees' daily productivity records.

| Column | Description | Constraint |
|---|---|---|
| productivity_id | Unique productivity record identifier | Primary Key |
| employee_id | Employee associated with the record | Foreign Key |
| department_id | Department where the employee actually worked | Foreign Key |
| work_date | Date of the productivity record | |
| units_processed | Total units processed | |
| hours_worked | Total working hours | |
| created_datetime | Record creation date and time | |
| updated_datetime | Last record update date and time | |

**Design Decisions:**

- An employee may work in multiple departments on the same day.
- Each record represents one employee, one department, and one workday.
- A unique constraint will be applied to:

  `UNIQUE(employee_id, department_id, work_date)`

- UPH (Units Per Hour) will be calculated rather than stored.

**UPH Calculation:**

UPH = Units Processed / Hours Worked

Example:

| Employee | Department | Units Processed | Hours Worked | UPH |
|---|---|---:|---:|---:|
| John | Packing | 200 | 4 | 50 |
| John | Stowing | 180 | 4 | 45 |

John worked in two departments on the same day, so two productivity records are stored.

### 3.4 daily_attendance

**Purpose:** Store employee attendance and scheduled shift information.

| Column | Description | Constraint |
|---|---|---|
| attendance_id | Unique attendance record identifier | Primary Key |
| employee_id | Employee associated with the record | Foreign Key |
| attendance_date | Scheduled attendance date | |
| scheduled_start_time | Scheduled shift start time | |
| scheduled_end_time | Scheduled shift end time | |
| actual_check_in_time | Actual employee check-in time | Nullable |
| actual_check_out_time | Actual employee check-out time | Nullable |
| attendance_status | Attendance status | Present / Absent / Excused |
| created_datetime | Record creation date and time | |
| updated_datetime | Last record update date and time | |

**Design Decisions:**

- Attendance status will have three values: `Present`, `Absent`, and `Excused`.
- `Excused` represents an approved absence.
- Actual check-in and check-out times can be NULL when the employee is absent.
- An employee may have multiple attendance records on the same date, such as split shifts.
- A unique constraint on `employee_id` and `attendance_date` will not be applied.
- Late check-in, early check-in, late check-out, and early check-out will be calculated during analysis rather than stored as attendance statuses.

---

## 4. Table Relationships

The database relationships are:

| Parent Table | Child Table | Relationship |
|---|---|---|
| departments | employees | One-to-Many |
| employees | daily_productivity | One-to-Many |
| departments | daily_productivity | One-to-Many |
| employees | daily_attendance | One-to-Many |

### Entity Relationship Diagram

```mermaid
erDiagram
    departments ||--o{ employees : contains
    employees ||--o{ daily_productivity : generates
    departments ||--o{ daily_productivity : records
    employees ||--o{ daily_attendance : has
```

### Important Relationship Notes

**Employee's assigned department vs. actual working department**

The `employees.department_id` column represents the employee's assigned department.

The `daily_productivity.department_id` column represents the department where the employee actually worked on a particular day.

These two departments may be different.

For example, an employee assigned to Packing may work in Stowing on a particular day.

---

## 5. Project Phases

| Phase | Description | Status |
|---|---|---|
| Phase 1 | Business Requirements | Completed |
| Phase 2 | Database Design | In Progress |
| Phase 3 | Dataset Creation | Pending |
| Phase 4 | SQL Analysis | Pending |
| Phase 5 | Data Validation | Pending |
| Phase 6 | GitHub Documentation | Pending |

---

## 6. Technology

- **Database:** MySQL 8.0
- **Database Client:** MySQL Workbench
- **Query Language:** SQL
- **Documentation:** Markdown
- **Version Control:** Git and GitHub

---

## 7. Next Steps

1. Finalize the database design.
2. Create the project database.
3. Create the four database tables.
4. Define primary keys, foreign keys, and required constraints.
5. Insert fictional warehouse data.
6. Begin SQL analysis based on business requirements.
