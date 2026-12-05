# 🧠 LeetCode SQL Solutions

A collection of **solved LeetCode SQL problems** written in **PostgreSQL** to strengthen SQL querying, database concepts, and analytical thinking. Every solution is self-contained: you can create the tables, insert the sample data, and run the query yourself.

---

## 📊 Repository Progress

* ✅ **Problems Solved:** 100+
* 💻 **Database:** PostgreSQL
* 🛠 **Editor:** VS Code + SQLTools
* 🎯 **Goal:** Continuously solve and document LeetCode SQL problems
* 📈 **Focus:** Clean, optimized, and interview-ready SQL queries

---

## 📸 Preview

### Problem statement (620. Not Boring Movies)
![Problem statement and example](images/leet.png)

### Solutions and output in VS Code (SQLTools)
![SQL solutions running in SQLTools](images/leet2.png)

---

## 📌 Purpose of This Repository

* Improve SQL problem-solving skills
* Practice real-world database query scenarios
* Prepare for technical interviews
* Build a foundation for Data Analyst, Business Intelligence, and Backend Developer roles
* Track continuous learning and SQL progress

---

## 🛠 What Each Solution Contains

Every `.sql` file follows the same structure:

1. **Problem description** (as a comment at the top)
2. **Table creation** (`DROP TABLE IF EXISTS` + `CREATE TABLE`)
3. **Sample data** (`INSERT INTO`)
4. **Solution query** (sometimes with a second approach)

This means each file runs top to bottom with no extra setup.

---

## 🚀 Getting Started (Clone & Practice)

### 1. Prerequisites

| Tool | Purpose |
| ---- | ------- |
| [PostgreSQL](https://www.postgresql.org/download/) (v14+) | Database engine |
| [VS Code](https://code.visualstudio.com/) | Code editor |
| [SQLTools](https://marketplace.visualstudio.com/items?itemName=mtxr.sqltools) extension | Run SQL inside VS Code |
| SQLTools PostgreSQL/Cockroach Driver | Lets SQLTools connect to PostgreSQL |
| [Git](https://git-scm.com/) | Clone the repository |

### 2. Clone the repository

```bash
git clone https://github.com/AhamedNismi-2000/<your-repo-name>.git
cd <your-repo-name>
code .
```

### 3. Create a practice database

Open **pgAdmin** or **psql** and run:

```sql
CREATE DATABASE leetcode_sql;
```

### 4. Connect SQLTools to PostgreSQL

1. In VS Code, open the **Extensions** panel and install **SQLTools** and **SQLTools PostgreSQL/Cockroach Driver**.
2. Click the **SQLTools** icon in the sidebar and choose **Add New Connection**, then **PostgreSQL**.
3. Fill in the connection details:

   | Setting | Value |
   | ------- | ----- |
   | Connection name | `leetcode_sql` |
   | Server | `localhost` |
   | Port | `5432` |
   | Database | `leetcode_sql` |
   | Username | `postgres` (or your own user) |
   | Password | the password you set during PostgreSQL installation |

4. Click **Test Connection**, then **Save Connection**.
5. Right-click the connection and choose **Connect**.

### 5. Run a solution

1. Open any `.sql` file from the repository.
2. Select the part you want to run (for example the table creation, the inserts, or one solution query).
3. Press **Ctrl + E, Ctrl + E** (**Cmd + E, Cmd + E** on Mac) or right-click and choose **Run Selected Query**.
4. The result appears in a new **Query Results** tab.

> 💡 Run the script in order: create table → insert data → solution. Run each solution **one at a time** by selecting it, so the results don't mix.

---

## 🧪 Example: 620. Not Boring Movies

**Task:** Report movies with an odd-numbered `id` and a description that is not `"boring"`, ordered by `rating` in descending order.

### Solution 1: Direct filtering

```sql
SELECT id, movie, description, rating
FROM cinema
WHERE id % 2 = 1
  AND description <> 'boring'
ORDER BY rating DESC;
```

### Solution 2: CTE + LEFT JOIN (anti-join)

```sql
WITH boring AS (
    SELECT *
    FROM cinema
    WHERE description = 'boring'
)
SELECT c.*
FROM cinema c
LEFT JOIN boring b ON c.id = b.id
WHERE b.id IS NULL
  AND c.id % 2 <> 0
ORDER BY c.rating DESC;
```

### Expected output

| id | movie      | description | rating |
| -- | ---------- | ----------- | ------ |
| 5  | House card | Interesting | 9.1    |
| 1  | War        | great 3D    | 8.9    |

---

## 📚 SQL Topics Covered

* SELECT, WHERE, ORDER BY
* GROUP BY and HAVING
* Aggregate functions (COUNT, SUM, AVG, MIN, MAX)
* INNER, LEFT, RIGHT, and SELF JOINs
* Subqueries
* Common Table Expressions (CTEs)
* Window functions
* CASE expressions
* String, date, and time functions
* NULL handling
* Set operations
* Query optimization techniques

---

## 📈 Repository Statistics

| Metric          | Value                                |
| --------------- | ------------------------------------ |
| Problems Solved | **100+**                             |
| Database        | PostgreSQL                           |
| Difficulty      | Easy • Medium • Hard                 |
| Purpose         | SQL Practice & Interview Preparation |

---

## 👥 Intended Audience

* Computer Science students
* Aspiring Data Analysts
* Business Intelligence professionals
* Backend Developer candidates
* Anyone preparing for SQL technical interviews

---

## 🧯 Troubleshooting

| Problem | Fix |
| ------- | --- |
| `password authentication failed` | Re-check the username and password in your SQLTools connection |
| `connection refused` | Make sure the PostgreSQL service is running and the port is `5432` |
| `relation "cinema" does not exist` | Run the `CREATE TABLE` part of the file first |
| `duplicate key value violates unique constraint` | You ran the `INSERT` twice. Re-run the `DROP TABLE IF EXISTS` line first |
| Several queries run at once | Select only the query you want, then run it |

---

## 📌 Note

Many LeetCode SQL problems have more than one valid approach. These solutions prioritize **clarity, correctness, readability, and maintainability** and follow PostgreSQL syntax.

---

## 🤝 Contributing

Found a better approach? Feel free to open an issue or pull request.

---

## ⭐ Support

If this repository helped you, please give it a ⭐. It motivates me to keep solving and documenting more SQL problems.

---

## 👤 Author

<<<<<<< HEAD
**Nismi**: [GitHub](https://github.com/AhamedNismi-2000)
=======
**Nismi**: [GitHub](https://github.com/AhamedNismi-2000)
>>>>>>> 9b8b5051a043a6b9a1d960976f526ff90f825ad6
