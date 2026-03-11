# SQL-Library-Management-Analytics

## 🔍 Overview

This project demonstrates practical **SQL data analysis and database operations** using a **Library Management System** built on PostgreSQL.

The objective of the project is to showcase how SQL can be used to manage operational data, extract insights, and generate reports from a relational database.

The queries simulate real-world library operations such as **book management, member tracking, issue/return monitoring, overdue detection, and branch performance analysis**.

---

## 📁 Database Schema

The database consists of interconnected tables representing different parts of a library system:

* **books** – Book catalog with author, category, and rental price
* **members** – Registered library members
* **employees** – Staff working in library branches
* **branch** – Library branch information and managers
* **issued_status** – Records of issued books
* **return_status** – Records of returned books

These tables are connected through **primary and foreign key relationships** to simulate a real operational database.

---

## 🧰 Tech Stack

**Database:** PostgreSQL
**Tool Used:** pgAdmin / SQL Editor
**Query Language:** ANSI SQL

---

## 📊 Key SQL Concepts Demonstrated

| Concept                        | Application in Project                   |
| ------------------------------ | ---------------------------------------- |
| INSERT                         | Creating new book records                |
| UPDATE                         | Modifying member information             |
| JOIN operations                | Combining data across multiple tables    |
| Aggregate Functions            | COUNT, SUM for analytics                 |
| GROUP BY                       | Category level insights                  |
| CASE Statements                | Dynamic availability labels              |
| Subqueries                     | Filtering issued and returned books      |
| Common Table Expressions (CTE) | Manager–employee hierarchy queries       |
| Date & Time Operations         | Member registration and overdue tracking |

---

## 📌 Sample Queries & Business Insights

📚 **1. Create a New Book Record**
Insert new books into the catalog.

👤 **2. Update Member Information**
Modify member details such as address.

📊 **3. Books per Category**
Analyze library inventory distribution across categories.

📖 **4. Members Issuing Multiple Books**
Identify highly active library users.

🏷️ **5. Book Availability Label**
Use CASE statements to display friendly availability status.

🗓️ **6. Recently Registered Members**
Retrieve members registered within the last 180 days.

💰 **7. Rental Revenue by Category**
Calculate total income generated from book rentals.

👨‍💼 **8. Employee & Branch Manager Mapping**
Use CTE to display employees alongside their branch managers.

📕 **9. Books Not Yet Returned**
Identify currently issued books.

⏰ **10. Overdue Book Detection**
Detect members who have exceeded the borrowing period.

🏢 **11. Branch Performance Report**
Evaluate branch performance based on issues, returns, and revenue.

---

## 📈 Example Business Use Cases

* Monitoring **library revenue generated from rentals**
* Identifying **high-engagement members**
* Tracking **overdue books and potential penalties**
* Evaluating **branch-level operational performance**
* Understanding **inventory distribution across book categories**

---

## ✅ What I Learned

* Designing and querying a **relational database schema**
* Writing **clean and efficient SQL queries**
* Using **joins and subqueries** to combine multi-table data
* Implementing **CTEs for complex hierarchical queries**
* Extracting **business insights from operational datasets**
* Building **analytical reports directly from SQL**

---

## 📄 How to Use

1. Clone the repository
2. Import the **library database schema** into PostgreSQL
3. Load sample data into the tables
4. Run queries from the `queries.sql` file
5. Analyze outputs to understand different operational insights


