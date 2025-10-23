--- library management system

-- creating branch table
CREATE TABLE branch 
(
   branch_id VARCHAR(10) PRIMARY KEY,
   manager_id VARCHAR(10),
   branch_address VARCHAR(55),
   contact_no VARCHAR(10)
);

CREATE TABLE books 
(
   isbn VARCHAR(25)  PRIMARY KEY,
   book_title VARCHAR(75),
   category VARCHAR(10),
   rental_price FLOAT,
   status VARCHAR(15),
   author VARCHAR(25),
   publisher VARCHAR(55)
);

CREATE TABLE members 
(
  member_id VARCHAR(10)  PRIMARY KEY,
  member_name VARCHAR(25),
  member_address VARCHAR(75),
  reg_date DATE
);

CREATE TABLE issued_status 
(
 issued_id VARCHAR(10)  PRIMARY KEY,
 issued_member_id VARCHAR(10), --fk
 issued_book_name VARCHAR(75),
 issued_date DATE,
 issued_book_isbn VARCHAR(25), --fk
 issued_emp_id VARCHAR(10) --fk
);


CREATE TABLE return_status 
(
  return_id VARCHAR(10) PRIMARY KEY,
  issued_id VARCHAR(10),
  return_book_name VARCHAR(75),
  return_date DATE,
  return_book_isbn VARCHAR(20)
);


CREATE TABLE employees 
(
 emp_id VARCHAR(10)  PRIMARY KEY,
 emp_name VARCHAR(20),
 position VARCHAR(25),
 salary INT,
 branch_id VARCHAR(30)
);


-- add foreign key

ALTER TABLE issued_status
ADD CONSTRAINT fk_members
FOREIGN KEY (issued_member_id)
REFERENCES members(member_id);

ALTER TABLE issued_status
ADD CONSTRAINT fk_employees
FOREIGN KEY (issued_emp_id)
REFERENCES employees(emp_id);


ALTER TABLE employees
ADD CONSTRAINT fk_branch
FOREIGN KEY (branch_id)
REFERENCES branch(branch_id);



ALTER TABLE issued_status
ADD CONSTRAINT fk_issued_status
FOREIGN KEY (issued_id)
REFERENCES issued_status(issued_id);

ALTER TABLE issued_status
ADD CONSTRAINT fk_isbn
FOREIGN KEY (issued_book_isbn)
REFERENCES books(isbn);

ALTER TABLE return_status
DROP CONSTRAINT fk_return_status;

ALTER TABLE return_status
ADD CONSTRAINT fk_issued_status
FOREIGN KEY (issued_id)
REFERENCES issued_status(issued_id);


ALTER TABLE books
ALTER COLUMN category TYPE VARCHAR(25);

ALTER TABLE branch
ALTER COLUMN contact_no TYPE VARCHAR(20);

ALTER TABLE employees
ALTER COLUMN salary TYPE FLOAT;

ALTER TABLE issued_status
ALTER COLUMN issued_member_id TYPE VARCHAR(20);

-- creating new book record
INSERT INTO books(isbn, book_title, category, rental_price, status, author, publisher)
VALUES('978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.');
SELECT * FROM books;

--Update an Existing Member's Address
UPDATE members
SET member_address = '125 Oak St'
WHERE member_id = 'C103';

--Delete a Record from the Issued Status Table 
DELETE FROM issued_status
WHERE   issued_id =   'IS121';

--Retrieve All Books Issued by a Specific Employee
SELECT * FROM issued_status
WHERE issued_emp_id = 'E101'

-- Members Who Have Issued More Than One Book

SELECT
    issued_emp_id,
    COUNT(*)
FROM issued_status
GROUP BY 1
HAVING COUNT(*) > 1

--Create Summary Tables
CREATE TABLE book_issued_cnt AS
SELECT b.isbn, b.book_title, COUNT(ist.issued_id) AS issue_count
FROM issued_status as ist
JOIN books as b
ON ist.issued_book_isbn = b.isbn
GROUP BY b.isbn, b.book_title;

--Data Analysis & Findings
-- All Books in a Specific Category
SELECT * FROM books
WHERE category = 'Classic';

-- Total Rental Income by Category
SELECT 
    b.category,
    SUM(b.rental_price),
    COUNT(*)
FROM 
issued_status as ist
JOIN
books as b
ON b.isbn = ist.issued_book_isbn
GROUP BY 1

--Members Who Registered in the Last 180 Days
SELECT * FROM members
WHERE reg_date >= CURRENT_DATE - INTERVAL '180 days';

-- Employees with Their Branch Manager's Name and their branch details
SELECT 
    e1.emp_id,
    e1.emp_name,
    e1.position,
    e1.salary,
    b.*,
    e2.emp_name as manager
FROM employees as e1
JOIN 
branch as b
ON e1.branch_id = b.branch_id    
JOIN
employees as e2
ON e2.emp_id = b.manager_id

--Table of Books with Rental Price Above a Certain Threshold
CREATE TABLE expensive_books AS
SELECT * FROM books
WHERE rental_price > 7.00;

--List of Books Not Yet Returned
SELECT * FROM issued_status as ist
LEFT JOIN
return_status as rs
ON rs.issued_id = ist.issued_id
WHERE rs.return_id IS NULL;


















































