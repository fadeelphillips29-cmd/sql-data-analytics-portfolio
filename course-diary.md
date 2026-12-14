# Course Diary

A running, dated record of what I did in the course after the Step 0 setup.
The setup itself is in [environment-setup-log.md](environment-setup-log.md).

---

## 2026-11-11: Practice database built and loaded

**Phase:** 1 – SQL (preparation, before Lesson 1)

**What I did**
- Downloaded `business_db_setup.sql`, a script that builds a fictional industrial supplier's database (Karoo Industrial Supplies).
- Opened it in the pgAdmin Query Tool on `business_db` and ran it with F5.
- Saved the script and the database README in the `database/` folder of my repository.

**Result**
| Table | Rows |
|---|---|
| employees | 15 |
| customers | 42 |
| products | 26 |
| orders | 130 |
| order_items | 258 |
| sales_targets | 70 |
| production_log | 96 |

All counts matched the README. The query completed in 0.33 seconds with no errors.

**What I learned**
- A `.sql` script can build a whole database in one run: `CREATE TABLE` defines the structure and `INSERT` adds the data.
- The `DROP TABLE IF EXISTS` lines at the top let me re-run the script to reset the database. The "does not exist, skipping" notices on the first run are normal.
- The last query in the script checks the row counts. Checking results against an expected value is a habit I'll use in every lesson.

**Next:** check the certification courses, then Lesson 1 (Databases, tables, keys and relationships).
## 2026-11-11 – Lesson 1: Databases, tables, keys and relationships
- Learned: tables, rows, columns, primary and foreign keys, one-to-many, many-to-many (link table), self-reference, NULL.
- Practice: identified the keys of every table in business_db, traced customers -> orders -> order_items -> products, and explored the employees hierarchy in pgAdmin.
- Struggled with: telling a foreign key from an ordinary column, row meaning, and the direction of one-to-many. All corrected after feedback.
- Files added: sql/lessons/lesson-01-databases-tables-keys.md, sql/queries/lesson-01-exploring-tables.sql.
## 2026-11-13 – Lesson 2: SELECT, ORDER BY, DISTINCT and LIMIT
- Learned: choosing columns, sorting (ASC/DESC), DISTINCT, LIMIT, aliases and calculated columns.
- Practice: wrote my first queries on products and customers in pgAdmin and saved them as an .sql file.
- Struggled with: a column-name typo, sort direction, and the order of an AS alias. All fixed after reading the error messages and AI assistance.
- Files added: sql/lessons/lesson-02-select-basics.md, sql/queries/lesson-02-select-basics.sql.
## 2026-11-13 – Lesson 3: WHERE, operators, NULL handling and pattern matching
- Learned: filtering with comparison operators, AND/OR/NOT, BETWEEN, IN, LIKE and IS NULL.
- Practice: filtered products, customers and orders on business_db; first lesson reviewed with the sql-queries skill.
- Struggled with: text quotes and case, sort direction (again), and AND/OR precedence. All fixed after feedback.
- Files added: sql/lessons/lesson-03-where-filtering.md, sql/queries/lesson-03-where-filtering.sql.
## 2026-11-15 – Challenge 1: Loyalty call list
- Task: filter customers by province, industry and join date, sorted by longest-standing.
- Result: correct after fixing one comparison sign (> to <).
- Files added: sql/challenges/challenge-01-loyalty-call-list.md, sql/queries/challenge-01-loyalty-call-list.sql.
## 2026-11-15 – Bridge A: Constraints and designing tables
- Learned: PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE and CHECK, and how to design tables from a business description.
- Practice: read the constraints in business_db, designed machine downtime tables, and created them in a separate practice schema.
- Struggled with: answering every part of a question, and remembering UNIQUE and CHECK rules in a design.
- Files added: sql/lessons/bridge-a-constraints-design.md, sql/queries/bridge-a-constraints-design.sql.
### 2026-11-16: Lesson 4 (Aggregates)
Finished all three exercises and the bonus. Biggest lesson: read the question for the exact thing being asked, then pick the table and column for it. Downtime on Line A is 4.5% of planned time, which is the kind of number I could report at BAC.
### 2026-11-17: Challenge 2 (Order health check)
Built a one-row summary of Jul to Dec 2025 orders. 58 of 59 non-cancelled orders shipped (98.3%). Fixed a trailing-comma error and used COUNT(column) to count missing shipped dates.
### 2026-11-17: Lesson 5 (GROUP BY and HAVING)
Group counts added up to the 42 customers, and HAVING visibly removed a small status group. Downtime by line shows Line C is the worst at 6.7%, which is the sort of result I could take to a shift review at BAC. Top order (1023) is much larger than the rest and I still want to check it.
### 2026-11-20: Bridge B (CREATE, INSERT, UPDATE, DELETE)
Built a maintenance jobs table, inserted, updated and deleted rows, and saw a CHECK constraint reject a negative value. Biggest lesson: SELECT first with the same WHERE, and compare the row count before changing anything.
### 2026-11-20: Challenge 3 (Late deliveries by salesperson)
Got it right first time. Employee 5 has the most late orders (7), but a count is not a fair measure without total orders, so I want to build a late rate after JOINs. I also proved a filter was redundant by counting what it would catch.
### 2026-11-20: Lesson 6 (JOINs)
Joined orders with customer and salesperson names, found 9 customers who never ordered, built the organisation chart with a self-join, and proved a three-table join does not change the total revenue. Biggest lesson: read the output, because queries can run and still be wrong.
### 2026-11-20: Challenge 4 (Salesperson revenue ranking)
Got the three-table ranking right first time: Megan Fourie leads with 1.66M. Cross-checked the total, found cancelled orders hold about 486k of revenue, and learned that a very large order (1023) being "Shipped" does not prove it is correct.
### 2026-12-14: Challenge 5 (Category profitability)
Joined three tables to compare revenue and margin by category. Fixed my filter, order count and sort direction after feedback. A query can run without errors and still include the wrong rows.
### 2026-12-14: Challenge 6 (Province performance)
Used two LEFT JOINs to compare all customers with active customers by province. Learned that a WHERE filter can undo a LEFT JOIN. Recommended Gauteng for follow-up.
### 2026-12-14: Challenge 7 (Defect rates)
Compared defect rates and downtime by line and product. Fixed an aggregate in WHERE, the GROUP BY and the division order. Chose the Line C 900 mm fan to investigate because it has the most defective units and downtime.
### 2026-12-14: Challenge 8 (Sales rep scorecard)
Built a scorecard with a self-join, two more joins and HAVING. Learned the difference between average line value and average order value. Megan leads on revenue and Naledi on average order value.
