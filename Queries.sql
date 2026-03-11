--Create a New Book Record
INSERT INTO books (isbn, book_title, category, rental_price, status, author, publisher)
VALUES
('978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.');


--Update an Existing Member's Address
UPDATE members
SET member_address = '125 Oak St'
WHERE member_name = 'C103';


--Show each book category with the total number of books in that category
SELECT category, COUNT(category) AS total_books
FROM books
GROUP BY category
ORDER BY total_books DESC;


-- List Members Who Have Issued More Than One Book
SELECT m.member_id, m.member_name, COUNT(iss.issued_id) AS issued_bookes
FROM members AS m
JOIN issued_status AS iss ON m.member_id = iss.issued_member_id
GROUP BY m.member_id, m.member_name
HAVING COUNT(iss.issued_id) > 1;


--Show each book’s title with a friendly availability label
SELECT book_title,
CASE
	WHEN status = 'yes' THEN 'Available'
	ELSE 'issued out' END AS availability_label
FROM books;


--List Members Who Registered in the Last 180 Days
SELECT * FROM members
WHERE reg_date >= CURRENT_DATE - INTERVAL '180 days';



-- Total rental income by category
SELECT 
    b.category,
    SUM(b.rental_price * issue_counts.issue_count) AS total_income,
    SUM(issue_counts.issue_count) AS total_issues
FROM books AS b
JOIN (
    SELECT issued_book_isbn, COUNT(*) AS issue_count
    FROM issued_status
    GROUP BY issued_book_isbn
) AS issue_counts
  ON b.isbn = issue_counts.issued_book_isbn
GROUP BY b.category;


--List Employees with Their Branch Manager's Name and their branch 
WITH managers AS(
	SELECT b.manager_id, e.emp_name AS manager_name
	FROM branch b 
	JOIN employees e ON b.branch_id = e.branch_id
	WHERE e.emp_id = b.manager_id
)

SELECT b.*, e.emp_name, e.position, m.manager_name
FROM branch b
JOIN employees e ON b.branch_id = e.branch_id
JOIN managers m ON b.manager_id = m.manager_id
;




--Retrieve the List of Books Not Yet Returned
SELECT issued_id, issued_member_id, issued_book_name AS book_name
FROM issued_status
WHERE issued_id NOT IN (SELECT issued_id FROM return_status)




--Identify Members with Overdue Books
SELECT
	m.member_id,
	m.member_name,
	m.member_address,
	iss.issued_book_name,
	iss.issued_date,
	CURRENT_DATE - iss.issued_date AS overdues_date
FROM members AS m
JOIN issued_status AS iss ON m.member_id = iss.issued_member_id
WHERE issued_id NOT IN (SELECT issued_id FROM return_status)
ORDER BY (CURRENT_DATE - iss.issued_date) DESC
;



--Performance report for each branch
SELECT
	br.branch_id,
	br.branch_address,
	COUNT(iss.issued_id) AS issued_books,
	COUNT(rs.return_id) AS return_books,
	SUM(b.rental_price) AS revenue
FROM branch br
JOIN employees e ON br.branch_id = e.branch_id
JOIN issued_status iss ON iss.issued_emp_id = e.emp_id
LEFT JOIN return_status rs ON rs.issued_id = iss.issued_id
JOIN books b ON b.isbn = iss.issued_book_isbn
GROUP BY 1,2;