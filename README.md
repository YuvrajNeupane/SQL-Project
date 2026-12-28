# SQL practice for data analysis

MySQL exercises based on the questions a data analyst is asked at work: who earns above a threshold, who joined in a given period, and which records are incomplete. I add to this repository as I work through each topic.

## What is here

[`connection-test.sql`](connection-test.sql) creates a small employee table and answers a set of numbered questions against it. The records are synthetic and include missing and blank values on purpose, to practise handling imperfect data.

| Topic | Covered |
|---|---|
| Creating tables and inserting records | Yes |
| Filtering with `WHERE` and comparison operators | Yes |
| Combining conditions with `AND`, `OR` and `NOT` | Yes |
| `IN`, `BETWEEN` and `LIKE` | Yes |
| `NULL` handling, sorting and limiting | Next |
| Joins, subqueries, CTEs and window functions | Planned |
| Query optimisation and database design | Planned |

## Run it

1. Install MySQL 8.0 and create the practice database: `CREATE DATABASE sql_career_lab;`
2. Open `connection-test.sql` in VS Code (with SQLTools) or MySQL Workbench.
3. Run the statements one at a time, from top to bottom. This is a practice file, so running it all at once may stop on an error.

## Planned projects

- Retail sales analysis
- Customer behaviour analysis
- Inventory and supply chain analysis

**Tools:** MySQL 8.0, VS Code, SQLTools, Git
