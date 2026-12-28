<div align="center">

# 🛒 DATA DIGGER
### E-Commerce Store Database Management System

<p>
<img src="https://img.shields.io/badge/Database-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white">
<img src="https://img.shields.io/badge/Project-SQL%20Practice-2E8B57?style=for-the-badge">
<img src="https://img.shields.io/badge/Level-Beginner-brightgreen?style=for-the-badge">
</p>

**A simple database project to manage customers, orders, products and order details.**

</div>

---

## 📌 About the Project

Data Digger is a beginner-friendly e-commerce database project made using **MySQL**. It stores basic information about customers, their orders, available products and the products included in each order.

The project is useful for practising SQL commands and understanding how data is stored and managed in related tables.

## 🎯 Project Objectives

- Create and manage an e-commerce database.
- Store customer, order and product information.
- Insert, view, update and delete records.
- Filter and sort records using SQL.
- Perform calculations using aggregate functions.
- Find useful information from the stored data.

## 🗂️ Database Tables

| Table Name | Description |
|---|---|
| `Customers` | Stores customer details such as name, email and address. |
| `Orders` | Stores order date, customer ID and total amount. |
| `Products` | Stores product names, prices and stock quantity. |
| `OrderDetails` | Stores product and quantity information for each order. |

## 🛠️ SQL Operations Used

| SQL Command / Function | Purpose |
|---|---|
| `CREATE DATABASE` | Creates the database. |
| `CREATE TABLE` | Creates database tables. |
| `INSERT INTO` | Adds records to tables. |
| `SELECT` | Displays table data. |
| `UPDATE` | Changes existing records. |
| `DELETE` | Removes records. |
| `WHERE` | Filters records using a condition. |
| `BETWEEN` | Finds values within a given range. |
| `ORDER BY` | Sorts records. |
| `GROUP BY` | Groups records with the same value. |
| `SUM()` | Calculates the total. |
| `AVG()` | Calculates the average. |
| `MAX()` / `MIN()` | Finds the highest and lowest values. |
| `COUNT()` | Counts records. |
| `LIMIT` | Restricts the number of returned rows. |

## 📊 Example Tasks

- Display all customer records.
- Find customers with a particular name.
- Update a customer's address.
- Display orders placed by a selected customer.
- Find orders from the last 30 days.
- Calculate the highest, lowest and average order amount.
- Display products in descending order of price.
- Find products within a selected price range.
- Calculate total revenue from order details.
- Find the three most ordered products.

## 💻 Tools Used

- **MySQL** – Database management system.
- **MySQL Workbench** – Writing and executing SQL queries.

## ▶️ How to Run the Project

1. Download or clone this repository.
2. Open **MySQL Workbench**.
3. Connect to your MySQL server.
4. Open the `Data_Digger_Project.sql` file.
5. Execute the SQL statements.
6. Run the following commands to check the database:

```sql
USE DataDigger;
SHOW TABLES;
```

## 📁 Project Structure

```text
Data-Digger/
│
├── Data_Digger_Project.sql
└── README.md
```

## 📚 What I Practised

While making this project, I practised creating tables, defining primary and foreign keys, inserting records, modifying data, filtering results, sorting records and using aggregate functions in MySQL.

---

<div align="center">

### ✨ DATA DIGGER
**Learning SQL by working with a practical database project.**

</div>
