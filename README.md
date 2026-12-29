# Employee Views Lab (SQL Server)

A relational SQL Server project that models `Gender` and `Employee` tables, populates sample employee records, and demonstrates creating, querying, updating, altering, dropping, and joining SQL views.

## How to use

1. Clone or download this repository
2. Open `employee_views_lab.sql` in VS Code (with the **SQL Server (mssql)** extension) or SQL Server Management Studio (SSMS)
3. Connect to your local SQL Server instance (e.g., `localhost\SQLEXPRESS`)
4. Execute the full script sequentially using the `GO` batch separators to create the tables, populate sample data, and run all view operations

The script runs from schema creation (`CREATE TABLE`) and data insertion (`INSERT INTO`) through view creation (`CREATE VIEW`), data modification (`INSERT`, `UPDATE`, `DELETE`), view management (`ALTER VIEW`, `DROP VIEW`), and an aggregated `INNER JOIN` query.

## Features

- **[Relational schema]**: organizes data across two tables (`Gender` and `Employee`) with primary key constraints and matching `INT` identifier types
- **[View creation & projection]**: creates full (`vwEmployee`) and column-filtered (`vwEmployee1`) views to simplify access and hide sensitive fields like `Salary`
- **[Updatable views (DML)]**: demonstrates `INSERT`, `UPDATE`, and `DELETE` operations performed directly through `vwEmployee` that reflect in the base `Employee` table
- **[View lifecycle management]**: modifies view definitions with `ALTER VIEW` and removes unused views with `DROP VIEW`
- **[Joined views & aggregation]**: combines `Employee` and `Gender` using `INNER JOIN` inside `vw1` and computes the maximum salary with `MAX(Salary)`

## Programming Language

- SQL (Microsoft SQL Server / T-SQL)

## Development Tools

- Visual Studio Code (with SQL Server `mssql` extension)
- Microsoft SQL Server 2025 Express Edition
- GitHub

## Project Structure

```text
SQL/
├── employee_views_lab.sql
└── README.md
```

## Author

**Raha Nasser Algethami**

**Computer engineering student**

**Saudi Arabia**
