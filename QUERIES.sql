-- Library Management System - SQL Query Reference
-- All queries for the assignment requirements

-- ========================================
-- 1. Basic SELECT with WHERE (5 points)
-- ========================================
-- Find all books published after 2020 that belong to the 'Science' category

SELECT b.title, b.isbn, b.publication_year, c.category_name
FROM books b
JOIN categories c ON b.category_id = c.category_id
WHERE b.publication_year > 2020 
  AND c.category_name = 'Science';


-- ========================================
-- 2. JOIN Operations (5 points)
-- ========================================
-- List all books with their category names and author names

SELECT 
    b.title AS book_title,
    c.category_name,
    a.author_name
FROM books b
LEFT JOIN categories c ON b.category_id = c.category_id
LEFT JOIN book_authors ba ON b.book_id = ba.book_id
LEFT JOIN authors a ON ba.author_id = a.author_id
ORDER BY b.title, a.author_name;


-- ========================================
-- 3. Aggregation with GROUP BY (5 points)
-- ========================================
-- Show the total number of books available in each category

SELECT 
    c.category_name,
    COUNT(b.book_id) AS total_books,
    SUM(b.available_copies) AS available_copies
FROM categories c
LEFT JOIN books b ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_books DESC;


-- ========================================
-- 4. Subquery/IN Clause (5 points)
-- ========================================
-- Find all members who have never borrowed any books

SELECT 
    member_id,
    CONCAT(first_name, ' ', last_name) AS member_name,
    email,
    membership_type
FROM members
WHERE member_id NOT IN (
    SELECT DISTINCT member_id 
    FROM borrowings
);


-- ========================================
-- 5. Date Functions and WHERE (5 points)
-- ========================================
-- Find all books that are currently overdue

SELECT 
    b.title AS book_title,
    b.isbn,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    br.borrow_date,
    br.due_date,
    DATEDIFF(CURDATE(), br.due_date) AS days_overdue
FROM borrowings br
JOIN books b ON br.book_id = b.book_id
JOIN members m ON br.member_id = m.member_id
WHERE br.return_date IS NULL 
  AND br.due_date < CURDATE()
ORDER BY days_overdue DESC;


-- ========================================
-- 6. UPDATE Operation (5 points)
-- ========================================
-- A book with ISBN '978-0451524935' has 2 new copies added

UPDATE books
SET 
    total_copies = total_copies + 2,
    available_copies = available_copies + 2
WHERE isbn = '978-0451524935';

-- Verify the update
SELECT isbn, title, total_copies, available_copies
FROM books
WHERE isbn = '978-0451524935';


-- ========================================
-- 7. Window Function - Ranking (5 points)
-- ========================================
-- Rank authors by the number of books they've written

SELECT 
    a.author_name,
    a.nationality,
    COUNT(ba.book_id) AS book_count,
    RANK() OVER (ORDER BY COUNT(ba.book_id) DESC) AS author_rank
FROM authors a
LEFT JOIN book_authors ba ON a.author_id = ba.author_id
GROUP BY a.author_id, a.author_name, a.nationality
ORDER BY author_rank;


-- ========================================
-- 8. Complex JOIN with Multiple Conditions (5 points)
-- ========================================
-- Find all 'Student' members who have borrowed 'Fiction' books in the last 30 days

SELECT DISTINCT
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.email,
    b.title AS book_title,
    br.borrow_date
FROM members m
JOIN borrowings br ON m.member_id = br.member_id
JOIN books b ON br.book_id = b.book_id
JOIN categories c ON b.category_id = c.category_id
WHERE m.membership_type = 'Student'
  AND c.category_name = 'Fiction'
  AND br.borrow_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
ORDER BY br.borrow_date DESC;


-- ========================================
-- 9. Data Modification with INSERT (5 points)
-- ========================================
-- Add a new member: Sarah Johnson, email 'sarah.j@email.com', Student membership, joined today

INSERT INTO members (first_name, last_name, email, membership_type, join_date, phone)
VALUES ('Sarah', 'Johnson', 'sarah.j@email.com', 'Student', CURDATE(), NULL);

-- Verify the insert
SELECT * FROM members WHERE email = 'sarah.j@email.com';


-- ========================================
-- 10. Advanced Analytics with Window Functions (10 points)
-- ========================================
-- For each member, show total books borrowed, average borrowing duration,
-- and rank by borrowing frequency within their membership type

SELECT 
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.membership_type,
    COUNT(br.borrowing_id) AS total_books_borrowed,
    ROUND(AVG(
        CASE 
            WHEN br.return_date IS NOT NULL 
            THEN DATEDIFF(br.return_date, br.borrow_date)
            ELSE DATEDIFF(CURDATE(), br.borrow_date)
        END
    ), 2) AS avg_borrowing_days,
    RANK() OVER (
        PARTITION BY m.membership_type 
        ORDER BY COUNT(br.borrowing_id) DESC
    ) AS rank_in_type
FROM members m
LEFT JOIN borrowings br ON m.member_id = br.member_id
GROUP BY m.member_id, m.first_name, m.last_name, m.membership_type
ORDER BY m.membership_type, rank_in_type;


-- ========================================
-- BONUS QUERIES - Additional Useful Queries
-- ========================================

-- View current borrowings (using the view)
SELECT * FROM vw_current_borrowings;

-- Complete book information (using the view)
SELECT * FROM vw_books_full_info ORDER BY title;

-- Member statistics (using the view)
SELECT * FROM vw_member_statistics ORDER BY total_books_borrowed DESC;

-- Books with no borrowings
SELECT b.title, b.isbn, b.publication_year
FROM books b
LEFT JOIN borrowings br ON b.book_id = br.book_id
WHERE br.borrowing_id IS NULL;

-- Most borrowed books
SELECT 
    b.title,
    COUNT(br.borrowing_id) AS borrow_count
FROM books b
JOIN borrowings br ON b.book_id = br.book_id
GROUP BY b.book_id, b.title
ORDER BY borrow_count DESC
LIMIT 10;

-- Members with fines
SELECT 
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    SUM(br.fine_amount) AS total_fines
FROM members m
JOIN borrowings br ON m.member_id = br.member_id
WHERE br.fine_amount > 0
GROUP BY m.member_id, m.first_name, m.last_name
ORDER BY total_fines DESC;

-- Category popularity by borrowings
SELECT 
    c.category_name,
    COUNT(br.borrowing_id) AS times_borrowed
FROM categories c
JOIN books b ON c.category_id = b.category_id
JOIN borrowings br ON b.book_id = br.book_id
GROUP BY c.category_id, c.category_name
ORDER BY times_borrowed DESC;

-- Books that are always checked out
SELECT 
    b.title,
    b.isbn,
    b.total_copies,
    b.available_copies
FROM books b
WHERE b.available_copies = 0;

-- Member activity summary
SELECT 
    m.membership_type,
    COUNT(DISTINCT m.member_id) AS member_count,
    COUNT(br.borrowing_id) AS total_borrowings,
    ROUND(AVG(br.fine_amount), 2) AS avg_fine
FROM members m
LEFT JOIN borrowings br ON m.member_id = br.member_id
GROUP BY m.membership_type;
