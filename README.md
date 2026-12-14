# sql_practical_project




📚 Smart Library Management System (MySQL)

A MySQL-based Smart Library Management System designed to manage
authors, library members, books, and borrowing transactions. This
project demonstrates practical SQL concepts, from database creation and
data manipulation to joins, subqueries, aggregate functions, window
functions, and conditional logic.


📌 Project Overview
The database is named SmartLibraryDB. It contains four related tables:

Table Purpose

Authors Stores author details such as name
and email.

Members Stores library member information
and membership dates.

Books Stores book details, categories,
prices, availability, and author
references.

Transactions Records book borrowing and return
activity, including fines.

🧰 Technologies Used
MySQL
SQL
🗂️ Database Structure
The project uses primary keys, foreign keys, unique constraints,
NOT NULL constraints, default values, and check constraints.

Relationships
One author can be associated with multiple books.
One member can have multiple borrowing transactions.
One book can appear in multiple borrowing transactions.
Books.author_id references Authors.author_id.
Transactions.member_id references Members.member_id.
Transactions.book_id references Books.book_id.
Foreign-key rules use ON UPDATE CASCADE and ON DELETE RESTRICT to
preserve referential integrity.


✨ Features and SQL Concepts Demonstrated

1. Database and Table Creation
CREATE DATABASE IF NOT EXISTS
USE
CREATE TABLE IF NOT EXISTS
Primary and foreign keys
UNIQUE, NOT NULL, DEFAULT, and CHECK constraints
AUTO_INCREMENT

2. Data Manipulation
INSERT INTO
UPDATE
Safe deletion examples using NOT EXISTS
Updating available book copies when a book is borrowed or returned

3. Filtering and Sorting
WHERE, AND, OR, and NOT
ORDER BY
LIMIT
GROUP BY
HAVING

4. Aggregate Functions
COUNT()
SUM()
AVG()
MAX()
MIN()
Examples include counting books by category, calculating average book
price, finding the most borrowed book, and calculating total fines.

5. Joins
INNER JOIN
LEFT JOIN
RIGHT JOIN
FULL OUTER JOIN equivalent using LEFT JOIN and RIGHT JOIN with
UNION
Note: MySQL does not directly support FULL OUTER JOIN; the project
demonstrates an equivalent result using UNION.

6. Subqueries
Nested subqueries
Multi-level subqueries
IN
NOT EXISTS
Scalar subquery examples

7. Date and Time Functions
CURDATE()
DATE_SUB()
DATE_ADD()
DATEDIFF()
YEAR()
DATE_FORMAT()
The project includes examples for calculating borrowing duration and
late-return fines.

8. String Functions
UPPER()
TRIM()
COALESCE()
NULLIF()

9. Window Functions
RANK()
COUNT() OVER()
AVG() OVER()
PARTITION BY
ORDER BY
Window frames such as
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
Moving averages

10. Conditional Logic
CASE
EXISTS
Examples classify members as Active or Inactive based on recent
borrowing activity and books as New Arrival, Classic, or Regular based
on publication date.

🧾 Sample Data
The SQL script inserts sample records for: - 5 authors - 6 members - 10
books - 12 borrowing transactions

It also includes additional test records and practical SELECT,
UPDATE, and deletion examples. Transaction and membership dates use
relative date functions such as CURDATE() and DATE_SUB(), so
date-based queries remain useful when the script is run later.

🚀 How to Run the Project ?

Install and open MySQL Workbench or another MySQL client.
Open the project's .sql file.
Review the script, then execute it from the beginning.
The script creates and selects the SmartLibraryDB database,
creates the tables, and inserts sample data.
Run the example queries to explore the results.

Optional: Reset the Tables

The SQL file includes commented-out DROP TABLE IF EXISTS statements
near the beginning. Uncomment them only if you want to delete the
existing project tables and recreate them. This will remove the data
currently stored in those tables.

⚠️ Important Notes

The late-fine example assumes a 14-day loan period and a fine
rate of ₹5 per late day. These are assumptions used for the
practical query; the schema does not contain a due_date column.
The DELETE examples are commented out to prevent accidental data
loss.


A member with transaction records cannot be deleted while the
foreign-key restriction is in place. Related transaction records
must be handled first.
The borrow/return availability updates are demonstration queries. In
a real application, borrowing and returning should update
transaction records and book availability together, preferably
within a database transaction.


📂 Suggested Repository Structure
Smart-Library-Management-System/
│
├── Smart_Library_Management_System.sql
└── README.md
Rename the SQL filename in the structure above if your actual file uses
a different name.

🎯 Learning Outcomes
By completing this project, you can practise:

Designing a relational database
Creating tables and defining relationships
Maintaining data integrity with constraints
Writing queries to retrieve and modify data
Combining information from multiple tables
Using subqueries and aggregate functions
Applying date, string, and conditional functions
Analysing records with SQL window functions


👨‍💻 Author
Hitesh

⭐ If you find this project useful, feel free to star the repository!




