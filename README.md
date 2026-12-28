# SQL practice for data analysis

MySQL exercises based on the questions a data analyst is asked at work: who earns above a threshold, who joined in a given period, and which records are incomplete. I add to this repository as I work through each topic.

## What is here

[`phase1_fundamentals.sql`](phase1_fundamentals.sql) creates a small employee table and answers a set of numbered questions against it. The records are synthetic and include missing and blank values on purpose, to practise handling imperfect data.

| Topic | Covered |
|---|---|
| Creating tables and inserting records | Yes |
| Filtering with `WHERE` and comparison operators | Yes |
| Combining conditions with `AND`, `OR` and `NOT` | Yes |
| `IN`, `BETWEEN` and `LIKE` | Yes |
| `NULL` handling, sorting and limiting | Next |
| Joins, subqueries, CTEs and window functions | Planned |
| Query optimisation and database design | Planned |

## Example

Employees in IT or HR who earn at least £45,000:

```sql
SELECT name, department, salary
FROM phase1_employees
WHERE (department = 'IT' OR department = 'HR')
  AND salary >= 45000;
```

The brackets matter. MySQL evaluates `AND` before `OR`, so without them the salary condition would apply only to HR, and every IT employee would be returned.

## Run it

1. Install MySQL 8.0.
2. Open `phase1_fundamentals.sql` in VS Code (with SQLTools) or MySQL Workbench.
3. Run it from top to bottom. It creates the `sql_career_lab` database and both practice tables. To run it again, drop the database first.

## Planned projects

- Retail sales analysis
- Customer behaviour analysis
- Inventory and supply chain analysis

**Tools:** MySQL 8.0, VS Code, SQLTools, Git
