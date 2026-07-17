# MySQL Store Database Activity

Student: John Dexter P. Obut  
Batch: OJT Batch 1  
Date: July 17, 2026

---

# Purpose of the Database

This database is designed to manage a small online store. It stores customer information, product details, customer orders, and the products included in each order. The database helps organize sales records, monitor inventory, and maintain customer order history efficiently.

---

# Table Relationships

The database consists of four tables:

| Table         | Description                                                                    |
|               |                                                                                |
| `customers`   | Stores customer information such as name, email, and registration date.        |
| `products`    | Stores product details including name, category, price, and stock quantity.    |
| `orders`      | Stores customer orders and their status.                                       |
| `order_items` | Stores the products included in each order along with quantity and price.      |

## Relationships

- One customer can place many orders.
- One order can contain many order items.
- One product can appear in many order items.

Relationship Diagram:

```
customers
    |
    | 1
    |
    |----< orders
              |
              | 1
              |
              |----< order_items >---- products
```

---

# Difference Between INNER JOIN and LEFT JOIN

**INNER JOIN**
- Returns only matching records from both tables.
- Non-matching records are excluded.

**LEFT JOIN**
- Returns all records from the left table, even if there is no matching record in the right table.
- If there is no match, the columns from the right table display `NULL` values.

### Example

**INNER JOIN**

```sql
SELECT customers.name, orders.order_id
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;
```

Result:
Only customers who have placed orders are displayed.

---

**LEFT JOIN**

```sql
SELECT customers.name, orders.order_id
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;
```

Result:
All customers are displayed, including those who have not placed any orders.

---

# How to Execute the SQL File

## 1. Import the SQL File

Using Git Bash:

```bash
winpty docker exec -i local-mysql mysql -u root -p < batch1_mysql_activity.sql
```

Enter the password:

```
rootpassword
```

---

## 2. Open MySQL

```bash
winpty docker exec -it local-mysql mysql -u root -p
```

Password:

```
rootpassword
```

---

## 3. Select the Database

```sql
USE ojt_store;
```

---

# Most Difficult SQL Query

The most difficult query was generating the total amount spent by each customer.

This query required joining multiple tables (`customers`, `orders`, and `order_items`), calculating the total purchase using the `SUM()` function, grouping the records using `GROUP BY`, and filtering the results using the `HAVING` clause.

Through this query, I learned the difference between the `WHERE` clause, which filters rows before grouping, and the `HAVING` clause, which filters grouped results after aggregation.

---

# What I Learned

During this activity, I learned:

- How to install and use MySQL inside a Docker container.
- How to create databases and tables.
- How to define Primary Keys and Foreign Keys.
- How to insert, update, and delete records.
- How to retrieve data using SQL queries.
- How to combine tables using INNER JOIN and LEFT JOIN.
- How to use aggregate functions such as COUNT(), SUM(), AVG(), MAX(), and MIN().
- How to use GROUP BY and HAVING to summarize data.
- How to document a project using a README.md file.

---

# Files Included

- `batch1_mysql_activity.sql` – Complete SQL script.
- `README.md` – Project documentation.
- `screenshots/` – Screenshots showing the execution of SQL queries.

---

# Conclusion

This activity helped me understand how relational databases work and how SQL is used to manage and retrieve data efficiently. I also gained experience using Docker to run MySQL and learned how to document a database project properly using a README file.