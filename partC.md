
### Q1 — Logical Execution Order

The database processes clauses in a specific sequence, which is different from how we write them:

1. **FROM / JOIN** (Gather the data)
2. **WHERE** (Filter rows)
3. **GROUP BY** (Aggregate rows)
4. **HAVING** (Filter groups)
5. **Wndow Functions** (OVER() clause)))
6. **SELECT** (Pick columns and process  **Aliases** )
7. **ORDER BY** (Sort results)
8. **LIMIT / OFFSET** (Restrict output)

**Why it matters for Aliases:**

Because `SELECT` happens near the end, you cannot use an alias defined in the `SELECT` clause within the `WHERE` or `GROUP BY` clauses—the database hasn't "created" that alias yet when those filters are running.

---

### Q2 — Window Function Solution

To compare individual rows against aggregates without subqueries, use  **Window Functions** :

**SQL**

```
SELECT 
    name, 
    salary, 
    AVG(salary) OVER(PARTITION BY department) AS dept_avg
FROM employees
WHERE salary > AVG(salary) OVER();
```


### Q3 (Debug) — The Aggregate Filter Bug

**The Bug:** You cannot use an aggregate function like `AVG()` in a `WHERE` clause.

**The Reason:** `WHERE` filters individual rows *before* the data is grouped. To filter based on the result of a calculation like an average, you must use the `HAVING` clause, which runs *after* grouping.

**The Fix:**

**SQL**

```
SELECT department, AVG(salary) as avg_sal
FROM employees
GROUP BY department
HAVING AVG(salary) > 70000;
```
