# Library-Management-System-SQL-Project
This project implements a Library Management System database designed using SQL. It simulates the core operations of a library — managing books, members, employees, issuing and returning books, and analyzing rental activity.
The project demonstrates data modeling, relational integrity, and analytical querying — skills essential for database management and data analysis roles.

🏗️ Database Schema
Entity-Relationship Summary
Table	Description
branch	Stores library branch details and manager assignments.
books	Catalog of all books with categories, rental prices, and availability status.
members	Member registry including registration dates and addresses.
employees	Library employees with position, salary, and branch information.
issued_status	Records of issued books, including issuing employee and member.
return_status	Tracks book returns associated with issued transactions.
🔑 Schema Highlights

Primary & Foreign Keys: Enforce relational integrity between entities.

Data Types: Appropriate use of VARCHAR, DATE, and FLOAT for clarity and scalability.

Referential Integrity: FOREIGN KEY constraints ensure consistent links between books, members, and employees.

Normalization: Tables are structured up to 3NF, minimizing redundancy.

💾 Example Records
INSERT INTO branch VALUES ('B001', 'E101', '45 Library Rd', '555-1234');
INSERT INTO employees VALUES ('E101', 'Jane Smith', 'Manager', 55000, 'B001');
INSERT INTO members VALUES ('C101', 'John Doe', '123 Elm St', '2024-02-15');
INSERT INTO books VALUES ('978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.');

🧩 Key Operations
Data Manipulation
-- Add a new book record
INSERT INTO books (isbn, book_title, category, rental_price, status, author, publisher)
VALUES ('978-0-14118-776-1', '1984', 'Dystopian', 7.50, 'yes', 'George Orwell', 'Secker & Warburg');

-- Update a member’s address
UPDATE members
SET member_address = '125 Oak St'
WHERE member_id = 'C103';

-- Delete an issued record
DELETE FROM issued_status
WHERE issued_id = 'IS121';

📊 Analytical Queries
1. Total Rental Income by Category
SELECT 
    b.category,
    SUM(b.rental_price) AS total_income,
    COUNT(*) AS total_issued
FROM issued_status AS ist
JOIN books AS b
ON b.isbn = ist.issued_book_isbn
GROUP BY b.category;

2. Members Who Registered in the Last 180 Days
SELECT * FROM members
WHERE reg_date >= CURRENT_DATE - INTERVAL '180 days';

3. Books Not Yet Returned
SELECT ist.issued_id, ist.issued_book_name
FROM issued_status AS ist
LEFT JOIN return_status AS rs
ON rs.issued_id = ist.issued_id
WHERE rs.return_id IS NULL;

4. Employees with Branch Manager Information
SELECT 
    e1.emp_name AS employee,
    e1.position,
    b.branch_address,
    e2.emp_name AS manager
FROM employees e1
JOIN branch b ON e1.branch_id = b.branch_id
JOIN employees e2 ON e2.emp_id = b.manager_id;

🧮 Summary Tables

To optimize reporting and insights:

CREATE TABLE book_issued_cnt AS
SELECT b.isbn, b.book_title, COUNT(ist.issued_id) AS issue_count
FROM issued_status ist
JOIN books b ON ist.issued_book_isbn = b.isbn
GROUP BY b.isbn, b.book_title;

🧠 Insights & Findings

Top-performing categories: Classics and Fiction tend to have the highest rental counts.

Member engagement: Recent members (within 180 days) are actively issuing books.

Revenue drivers: Rental income correlates strongly with category diversity and active branch operations.

🧰 Tech Stack

Database: PostgreSQL / MySQL (syntax compatible)

Tools: DB Browser for SQLite, DBeaver, or pgAdmin

Visualization (optional): dbdiagram.io for ERD representation

🚀 How to Run

Clone the repository:

git clone https://github.com/<your-username>/library-sql-project.git
cd library-sql-project


Open your SQL environment.

Execute the script:

\i SQL_script.sql


Explore the results using the example queries above.
