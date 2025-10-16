-- Library Management System Database
-- Drop existing database if it exists
DROP DATABASE IF EXISTS library_db;
CREATE DATABASE library_db;
USE library_db;

-- Members table
CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    membership_type ENUM('Student', 'Adult', 'Senior') NOT NULL,
    join_date DATE NOT NULL,
    phone VARCHAR(20)
);

-- Authors table
CREATE TABLE authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(100) NOT NULL,
    nationality VARCHAR(50)
);

-- Categories table
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT
);

-- Books table
CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(200) NOT NULL,
    publication_year INT,
    category_id INT,
    total_copies INT DEFAULT 1,
    available_copies INT DEFAULT 1,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Book-Authors junction table
CREATE TABLE book_authors (
    book_id INT,
    author_id INT,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES authors(author_id) ON DELETE CASCADE
);

-- Borrowings table
CREATE TABLE borrowings (
    borrowing_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE NULL,
    renewal_count INT DEFAULT 0,
    fine_amount DECIMAL(8,2) DEFAULT 0.00,
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE
);

-- Insert sample data for Categories
INSERT INTO categories (category_name, description) VALUES
('Fiction', 'Fictional literature including novels and short stories'),
('Science', 'Scientific texts and research publications'),
('History', 'Historical texts and biographies'),
('Technology', 'Technology and computer science books'),
('Biography', 'Life stories and memoirs'),
('Fantasy', 'Fantasy and magical realism'),
('Mystery', 'Mystery and thriller novels');

-- Insert sample data for Authors
INSERT INTO authors (author_name, nationality) VALUES
('George Orwell', 'British'),
('J.K. Rowling', 'British'),
('Isaac Asimov', 'American'),
('Stephen Hawking', 'British'),
('Yuval Noah Harari', 'Israeli'),
('Agatha Christie', 'British'),
('Neil Gaiman', 'British'),
('Carl Sagan', 'American'),
('Malcolm Gladwell', 'Canadian'),
('Gillian Flynn', 'American');

-- Insert sample data for Books
INSERT INTO books (isbn, title, publication_year, category_id, total_copies, available_copies) VALUES
('978-0451524935', '1984', 1949, 1, 5, 3),
('978-0439708180', 'Harry Potter and the Sorcerer''s Stone', 1997, 6, 8, 5),
('978-0553293357', 'Foundation', 1951, 2, 3, 2),
('978-0553380163', 'A Brief History of Time', 1988, 2, 4, 4),
('978-0062316097', 'Sapiens: A Brief History of Humankind', 2011, 3, 6, 4),
('978-0062073556', 'Murder on the Orient Express', 1934, 7, 4, 3),
('978-0060853983', 'American Gods', 2001, 6, 3, 2),
('978-0345539434', 'Cosmos', 1980, 2, 3, 3),
('978-0316346627', 'Outliers: The Story of Success', 2008, 5, 5, 5),
('978-0307588371', 'Gone Girl', 2012, 7, 7, 4),
('978-0141036144', 'Animal Farm', 1945, 1, 4, 2),
('978-0439139601', 'Harry Potter and the Goblet of Fire', 2000, 6, 6, 3),
('978-0553803723', 'I, Robot', 1950, 2, 3, 3),
('978-0062316110', '21 Lessons for the 21st Century', 2018, 3, 4, 4),
('978-0062073501', 'And Then There Were None', 1939, 7, 5, 4);

-- Insert sample data for Book-Authors relationships
INSERT INTO book_authors (book_id, author_id) VALUES
(1, 1),   -- 1984 by George Orwell
(2, 2),   -- Harry Potter 1 by J.K. Rowling
(3, 3),   -- Foundation by Isaac Asimov
(4, 4),   -- Brief History of Time by Stephen Hawking
(5, 5),   -- Sapiens by Yuval Noah Harari
(6, 6),   -- Murder on Orient Express by Agatha Christie
(7, 7),   -- American Gods by Neil Gaiman
(8, 8),   -- Cosmos by Carl Sagan
(9, 9),   -- Outliers by Malcolm Gladwell
(10, 10), -- Gone Girl by Gillian Flynn
(11, 1),  -- Animal Farm by George Orwell
(12, 2),  -- Harry Potter 4 by J.K. Rowling
(13, 3),  -- I, Robot by Isaac Asimov
(14, 5),  -- 21 Lessons by Yuval Noah Harari
(15, 6);  -- And Then There Were None by Agatha Christie

-- Insert sample data for Members
INSERT INTO members (first_name, last_name, email, membership_type, join_date, phone) VALUES
('John', 'Smith', 'john.smith@email.com', 'Adult', '2023-01-15', '555-0101'),
('Emily', 'Johnson', 'emily.j@email.com', 'Student', '2023-03-20', '555-0102'),
('Michael', 'Williams', 'michael.w@email.com', 'Senior', '2022-11-10', '555-0103'),
('Sarah', 'Brown', 'sarah.b@email.com', 'Adult', '2023-06-05', '555-0104'),
('David', 'Jones', 'david.jones@email.com', 'Student', '2024-01-12', '555-0105'),
('Lisa', 'Garcia', 'lisa.g@email.com', 'Adult', '2023-08-22', '555-0106'),
('Robert', 'Martinez', 'robert.m@email.com', 'Senior', '2022-05-30', '555-0107'),
('Jennifer', 'Davis', 'jennifer.d@email.com', 'Student', '2024-02-14', '555-0108'),
('James', 'Rodriguez', 'james.r@email.com', 'Adult', '2023-09-18', '555-0109'),
('Maria', 'Wilson', 'maria.w@email.com', 'Student', '2024-03-25', '555-0110');

-- Insert sample data for Borrowings
INSERT INTO borrowings (member_id, book_id, borrow_date, due_date, return_date, renewal_count, fine_amount) VALUES
-- Returned borrowings
(1, 1, '2024-09-01', '2024-09-22', '2024-09-20', 0, 0.00),
(2, 2, '2024-09-05', '2024-09-26', '2024-09-25', 0, 0.00),
(3, 4, '2024-09-10', '2024-10-01', '2024-09-28', 0, 0.00),
(4, 5, '2024-09-15', '2024-10-06', '2024-10-08', 0, 2.00),
(5, 6, '2024-09-20', '2024-10-11', '2024-10-10', 0, 0.00),

-- Current borrowings (not returned)
(1, 11, '2024-10-01', '2024-10-22', NULL, 0, 0.00),
(2, 12, '2024-10-05', '2024-10-26', NULL, 0, 0.00),
(6, 7, '2024-10-08', '2024-10-29', NULL, 0, 0.00),
(7, 3, '2024-10-10', '2024-10-31', NULL, 0, 0.00),

-- Overdue borrowings (past due date, not returned)
(8, 10, '2024-09-15', '2024-10-06', NULL, 0, 10.00),
(9, 1, '2024-09-20', '2024-10-11', NULL, 0, 5.00),

-- Recent Fiction borrowings by Students
(2, 2, '2024-09-25', '2024-10-16', NULL, 0, 0.00),
(5, 10, '2024-09-28', '2024-10-19', '2024-10-15', 0, 0.00),
(8, 11, '2024-10-01', '2024-10-22', NULL, 0, 0.00),

-- Additional borrowing history for analytics
(1, 5, '2024-08-01', '2024-08-22', '2024-08-20', 0, 0.00),
(1, 8, '2024-08-25', '2024-09-15', '2024-09-14', 0, 0.00),
(3, 1, '2024-08-10', '2024-08-31', '2024-09-02', 0, 1.00),
(3, 11, '2024-09-05', '2024-09-26', '2024-09-24', 0, 0.00),
(4, 2, '2024-08-15', '2024-09-05', '2024-09-04', 0, 0.00),
(6, 15, '2024-09-01', '2024-09-22', '2024-09-21', 0, 0.00),
(7, 6, '2024-08-20', '2024-09-10', '2024-09-08', 0, 0.00);

-- Create views for common queries

-- View: Books with Authors and Categories
CREATE VIEW vw_books_full_info AS
SELECT 
    b.book_id,
    b.isbn,
    b.title,
    b.publication_year,
    c.category_name,
    GROUP_CONCAT(a.author_name SEPARATOR ', ') AS authors,
    b.total_copies,
    b.available_copies
FROM books b
LEFT JOIN categories c ON b.category_id = c.category_id
LEFT JOIN book_authors ba ON b.book_id = ba.book_id
LEFT JOIN authors a ON ba.author_id = a.author_id
GROUP BY b.book_id, b.isbn, b.title, b.publication_year, c.category_name, b.total_copies, b.available_copies;

-- View: Current Borrowings
CREATE VIEW vw_current_borrowings AS
SELECT 
    br.borrowing_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.membership_type,
    b.title AS book_title,
    b.isbn,
    br.borrow_date,
    br.due_date,
    DATEDIFF(CURDATE(), br.due_date) AS days_overdue,
    br.fine_amount
FROM borrowings br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id
WHERE br.return_date IS NULL;

-- View: Member Borrowing Statistics
CREATE VIEW vw_member_statistics AS
SELECT 
    m.member_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.membership_type,
    m.email,
    COUNT(br.borrowing_id) AS total_books_borrowed,
    COUNT(CASE WHEN br.return_date IS NULL THEN 1 END) AS currently_borrowed,
    SUM(br.fine_amount) AS total_fines
FROM members m
LEFT JOIN borrowings br ON m.member_id = br.member_id
GROUP BY m.member_id, m.first_name, m.last_name, m.membership_type, m.email;

-- Insert admin note
INSERT INTO members (first_name, last_name, email, membership_type, join_date, phone) VALUES
('Admin', 'User', 'admin@library.com', 'Adult', CURDATE(), '555-0000');

COMMIT;
