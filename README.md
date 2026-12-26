# 🗂️ SQL_Tasks

Two SQL Server assignments, each kept on its own branch instead of piled into one folder. One branch is about **views** 👁️: saving a query once, then using it like a table. The other is about **subqueries and CTEs** 🔍: breaking a hard question into steps.

Both follow the same rhythm 🎵: the question, the query that answers it, the result it actually returned, and one line on what it taught.

```
main
├── 🧩 SQL_Views          12 views on a 5-table store database
└── 🔎 SubQueries_CTEs     9 subqueries + 7 CTEs on a company database
```

## 📦 What each branch holds

| Branch | Files | Script | Write-up |
|---|---|---|---|
| 🧩 `SQL_Views` | 2 | `Views.sql`, 356 lines | `Database_Views.pdf`, 11 pages |
| 🔎 `SubQueries_CTEs` | 2 | `Sub_CTEs.sql`, 135 lines | `SQL_Subqueries_CTEs.pdf`, 10 pages |

Three files per branch 📁: the script, the PDF, and a README. `main` holds this README and nothing else, so it stays the map 🗺️ rather than a copy of the work.

**28 questions answered in all** ✅: 12 view exercises and 16 subquery and CTE exercises, each one with its result and a one-line lesson.

## 🧩 `SQL_Views`

One script that builds its own world 🌍, then reports on it.

- 🗄️ Creates the database `hardware_store` and five tables: `customers`, `products`, `orders`, `shipments`, `payments`.
- 🧱 Fills them with 20 customers, 15 products, and 50 rows each of orders, shipments and payments, dated January and February 2026.
- 👁️ Creates **12 views**, each followed by a `SELECT *` so the result sits right under the definition.

**The ten main views** 📊: revenue per customer, customers with 3 or more orders, average order value per customer, revenue per product, quantity sold per product, orders per day, sales per day, payments by method, payments per day, shipments per carrier.

**The two bonus views** 🎁: order shipping status (a `LEFT JOIN` with `CASE` to mark orders shipped or not shipped) and a product price band (`CASE` ranges: budget, standard, premium).

The PDF 📄 is the write-up: every question with its code, a screenshot of the result grid, and the idea behind it. It closes with a note on `GO` ⚙️ and why `CREATE VIEW` has to start its own batch.

## 🔎 `SubQueries_CTEs`

One database, two ways to solve the same kind of question 🤔.

- 🗄️ Works in the database `SubQueryTask`, on four tables: `company`, `items`, `departments`, `employees`. Those come from the earlier lab 🧪, so the script does not create or fill them. It adds the two foreign keys 🔗 it needs, then queries.
- 🪜 **9 subquery answers**, from a correlated subquery in the `SELECT` list to a subquery used as a join table and nested subqueries for the lowest company average.
- 🧱 **7 CTE answers**, each naming its step (`AvgPrice`, `ItemCount`, `CompanyAvg`, `EmpCount`, ...) and then using it.

The PDF 📄 covers all 16: the question, a screenshot of the query with its result grid, and the lesson in one line 💡, such as "Multiplying by 1.0 keeps the decimals when calculating an average count".

## ▶️ Running it

Both scripts target **Microsoft SQL Server** (T-SQL) 🟦. Open the `.sql` file in **SQL Server Management Studio** and run it from the top, `GO` by `GO` ⚙️, since those separators are part of the code. `Views.sql` creates its own database and data 🌱. `Sub_CTEs.sql` expects the `SubQueryTask` tables to be there already 🧷.

## 🛠️ Tools

- 🟦 **Microsoft SQL Server** (T-SQL): the queries, the views and the CTEs.
- 🖥️ **SQL Server Management Studio**: writing, running and checking them. The `Results` and `Messages` grids in both PDFs come from that editor, and the `GO` note in the views report came out of hitting the batch rule.
- 🌿 **Git and GitHub**: one branch per topic, so each assignment can be read on its own.
- ✍️ **Markdown**: this README.
