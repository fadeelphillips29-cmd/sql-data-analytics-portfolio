# Mistakes and Fixes

| Date | Topic | What went wrong | Why it happened | Better approach |
|---|---|---|---|---|
| 2026-11-10 | Running Python scripts | `python test_setup.py` and later `test_db.py` said "No such file or directory" | The terminal was in my home or Desktop folder, not the folder holding the script | Check the end of the prompt, and use `cd folder-name` before running a script |
| 2026-11-10 | Database connection | `password authentication failed for user "postgres"` | The password typed at the prompt did not match the one set during install; the hidden prompt shows no characters, so it was hard to tell | Retype carefully. The error itself confirmed Python, SQLAlchemy and psycopg2 were working. Never store the password in a file |
| 2026-11-10 | PowerShell | Pasted several lines, got a `>>` prompt; also typed a command and forgot to press Enter | PowerShell treats a multi-line paste as one unfinished block | Run one command at a time, press Enter, and wait for the prompt to return |
| 2026-11-10 | Python installer | The download page offered the "install manager" and a brand-new 3.15 | The default button is not the best choice for a beginner setup | Use the standalone 64-bit Windows installer, tick Add python.exe to PATH, and prefer a slightly older stable version for library support |
| 2026-11-11 | Lesson 1 | Named production_date and target_month as foreign keys | They looked like identifiers, but no other table uses them as a key | Ask: which other table has a primary key matching this column? |
| 2026-11-11 | Lesson 1 | Described production_log rows as "downtime reason codes" and sales_targets rows as per day | Used one column, not the who / what / when columns | Read all key columns: sales_targets = employee + month; production_log = line + shift + product + day |
| 2026-11-11 | Lesson 1 | Skipped orders in the path from order_items to customers; named company_name as the connecting column | Connecting columns are PK/FK pairs; company_name is the result I want | Follow each foreign key one table at a time: order_items -> orders -> customers |
| 2026-11-11 | Lesson 1 | Named order_item_id as the link table | Mixed up a column with a table | The link table is order_items; it holds both order_id and product_id |
| 2026-11-11 | Lesson 1 | Said Ayesha was her own direct report; called employees-orders many-to-many | Confused "is" with "reports to"; did not check where the FK sits | Filter on manager_id = 3; the FK on the many side (orders.employee_id) means one-to-many |
| 2026-11-11 | Lesson 1 | WHERE product_id = '16' and assumed the ID | Quoting a number is a bad habit; the ID was not checked | Look the ID up by name first and leave numbers unquoted |
| 2026-11-13 | Lesson 2 | Typed unit_name instead of unit_price | Spelling mistake in a column name | Read the error message and caret; check column names in the Object Explorer |
| 2026-11-13 | Lesson 2 | Used ORDER BY unit_price DESC when cheapest first was asked | Did not match the sort direction to the question | Use ASC for smallest first; compare the first result row with the question |
| 2026-11-13 | Lesson 2 | Wrote margin_per_unit AS unit_price - unit_cost | Put the new name before AS | The expression comes first, the alias after AS: unit_price - unit_cost AS margin_per_unit |
| 2026-11-13 | Lesson 3 | Wrote WHERE category IN spares > 1000 | No quotes on text, IN used without a list, and the price test was not attached to unit_price | category = 'Spares' AND unit_price > 1000 |
| 2026-11-13 | Lesson 3 | Used ORDER BY unit_price ASC for "most to least expensive" (repeat of Lesson 2) | Did not match sort direction to the question | Underline the sort word in the question: most/highest = DESC, cheapest/oldest = ASC |
| 2026-11-13 | Lesson 3 | province = 'Gauteng' OR province = 'Western Cape' AND name LIKE '%Group' returned all Gauteng rows | AND is evaluated before OR | Use IN ('Gauteng', 'Western Cape') or brackets |
| 2026-11-13 | Lesson 3 | Filtered status NOT IN ('cancelled') and nothing was removed | Text is case sensitive; the data has 'Cancelled' | Match the exact capitalisation and check the result for what should be excluded |
| 2026-11-13 | Lesson 3 | Left industry out of the SELECT list | Did not check each requested column | Tick off every column named in the question |
| 2026-11-15 | Challenge 1 | Used customer_since > '2023-01-01' for "since before 2023" | Wrong comparison sign; the query ran with no error | "Before" is <; check one value in the result against each rule |
| 2026-11-16 | Lesson 4 | Searched the wrong table/columns for revenue | Did not check where quantity, price and discount live | Look at the table columns first; revenue = quantity * unit_price * (1 - discount) in order_items |
| 2026-11-16 | Lesson 4 | Aggregate and text column inside WHERE | WHERE filters rows before aggregating | Filter rows in WHERE; filter on aggregate results with HAVING (Lesson 5) |
| 2026-11-16 | Lesson 4 | MIN/MAX(order_id) instead of order_date | Used the ID because it looked like an order number | Use the column that holds what the question asks for (date) |
| 2026-11-16 | Lesson 4 | Unnamed aggregate column showed as "count" | Forgot the alias | Always add AS alias to calculated columns |
| 2026-11-17 | Challenge 2 | Trailing comma after the last column caused a syntax error at FROM | A comma tells SQL another column follows | No comma after the final item in the SELECT list |
| 2026-11-17 | Challenge 2 | Used average_freight instead of the requested avg_freight | Did not re-read the required column names | Match requested names exactly; other tools depend on them |
| 2026-11-17 | Lesson 5 | ORDER BY on a tied count gives an unpredictable order | Ties have no defined order | Add a second sort column, e.g. ORDER BY total_customers DESC, province |
| 2026-11-17 | Lesson 5 | Used an unnecessary ::numeric cast in ROUND | Column was already numeric | Only cast when the column type needs it; check the column type first |
| 2026-11-20 | Bridge B | Ran the whole editor, so CREATE TABLE failed ("already exists") and stopped the rest | F5 runs everything when nothing is highlighted | Highlight only the statement to run, and comment out statements that already worked |
| 2026-11-20 | Bridge B | Ran lesson example lines (including a DROP) without checking what they did | Treated illustrations as exercises | Read each statement before running it; never run DROP or DELETE without a check |
| 2026-11-20 | Challenge 3 | (No error) Improvement: late counts compare people unfairly | Counts ignore how many orders each person handled | Use a rate (late / total orders) once conditional counting or JOINs are available |
| 2026-11-20 | Lesson 6 | Wrote "employee" instead of "employees" in a JOIN | Table names must match exactly | Check the table list in the Explorer before writing a JOIN |
| 2026-11-20 | Lesson 6 | Used '' (empty) instead of ' ' (space) when joining first and last name | Easy to miss two quotes with nothing between them | Read the output, not just the Messages tab |
| 2026-11-20 | Lesson 6 | Swapped aliases (customers AS o, orders AS c), giving "column does not exist" | Alias used for the wrong table | Keep alias meaning consistent: c = customers, o = orders; the error hint names the likely fix |
| 2026-12-14 | Challenge 5 | Used HAVING to filter order status | Confused row filters with group filters | Rows go in WHERE, before GROUP BY |
| 2026-12-14 | Challenge 5 | Wrote 'cancelled', so cancelled orders stayed in the totals | Text is case sensitive (repeat of Lesson 3) | Match 'Cancelled' and compare the revenue total |
| 2026-12-14 | Challenge 5 | Used COUNT(order_id) after joining items | It counts order lines, not orders | COUNT(DISTINCT o.order_id) |
| 2026-12-14 | Challenge 5 | Sorted ASC when highest first was asked | Did not match the sort word | Highest = DESC |
| 2026-12-14 | Challenge 6 | Filtered order status in WHERE after a LEFT JOIN | It removed customers with no orders | Put the condition in ON |
| 2026-12-14 | Challenge 6 | Wrote 'cancelled' again | Did not check the stored value | Run SELECT DISTINCT status first |
| 2026-12-14 | Challenge 6 | Said Gauteng had the lowest conversion rate | Compared counts, not rates | Limpopo is lowest (50%); calculate the rate before claiming it |
| 2026-12-14 | Challenge 7 | Put SUM in WHERE (repeat of Lesson 4) | WHERE runs before grouping | Use HAVING after GROUP BY |
| 2026-12-14 | Challenge 7 | Grouped by line_name only | product_name was selected but not grouped | Group by every non-aggregated column |
| 2026-12-14 | Challenge 7 | Divided two integers before multiplying by 100.0 | Integer division drops decimals | Multiply by 100.0 first |
| 2026-12-14 | Challenge 8 | Used o.salesperson_id | Took the column name from the output heading | Check orders columns in the Object Explorer |
| 2026-12-14 | Challenge 8 | Used AVG for average order value | AVG averaged order lines | SUM divided by COUNT(DISTINCT order_id) |

