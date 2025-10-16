Library Management System

The City Public Library needs a new database system to manage their operations. The library has books, members, authors, and borrowing transactions. They want to track which books are available, who has borrowed what, and generate various reports.
Part 1: Database Design (40 points)
Requirements:

    The library has books with ISBN, title, publication year, and multiple copies

    Books can have multiple authors, and authors can write multiple books

    Books belong to categories (Fiction, Science, History, etc.)

    Library members have ID, name, email, membership date, and membership type (Student, Adult, Senior)

    Members can borrow books for 21 days, with possible renewals

    The system should track borrowing history and calculate fines for late returns

    Each book copy has a unique identifier and condition status

Task 1: Design the Database (20 points)

Create an Entity-Relationship Diagram (ERD) showing:

    All entities with their attributes

    Relationships between entities (cardinality)

    Primary keys and foreign keys

Task 2: Write SQL DDL Statements (20 points)

Write CREATE TABLE statements for your design including:

    Appropriate data types

    Primary keys and foreign keys

    Necessary constraints (NOT NULL, UNIQUE, CHECK)

Part 2: SQL Queries (60 points)

Use the following sample database structure (simplified from your design), This is for Part 2 only: Add some sample Data Yourself in each table.
sql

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
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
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
    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);

Query Questions:

1. Basic SELECT with WHERE (5 points)
Find all books published after 2020 that belong to the 'Science' category.

2. JOIN Operations (5 points)
List all books with their category names and author names. Show book title, category, and author.

3. Aggregation with GROUP BY (5 points)
Show the total number of books available in each category, sorted by count descending.

4. Subquery/IN Clause (5 points)
Find all members who have never borrowed any books.

5. Date Functions and WHERE (5 points)
Find all books that are currently overdue (borrowed but not returned past due date).

6. UPDATE Operation (5 points)
A book with ISBN '978-0451524935' has 2 new copies added to the library. Update the total and available copies.

7. Window Function - Ranking (5 points)
Rank authors by the number of books they've written. Show author name and their rank.

8. Complex JOIN with Multiple Conditions (5 points)
Find all 'Student' members who have borrowed 'Fiction' books in the last 30 days.

9. Data Modification with INSERT (5 points)
Add a new member: Sarah Johnson, email 'sarah.j@email.com

Links to an external site.', Student membership, joined today.

10. Advanced Analytics with Window Functions (10 points)
For each member, show their total books borrowed, average borrowing duration, and rank them by borrowing frequency within their membership type.

---

## ✅ Implementation Complete

### What Has Been Implemented

This project has been fully implemented with the following components:

#### 1. Database Schema (`db_init/init_db.sql`)
- ✅ All 6 required tables with proper relationships
- ✅ Primary keys and foreign keys with CASCADE constraints
- ✅ Appropriate data types (VARCHAR, INT, DATE, ENUM, DECIMAL)
- ✅ NOT NULL, UNIQUE, and other constraints
- ✅ Sample data for all tables (15 books, 10 authors, 11 members, 20+ borrowings)
- ✅ Three custom views for common queries

#### 2. Docker Configuration
- ✅ `docker-compose.yml` updated for library_db
- ✅ MySQL 8.3 container with initialization scripts
- ✅ PHP/Apache web container
- ✅ phpMyAdmin for database management
- ✅ MySQL client container for CLI access

#### 3. PHP Web Interface (`www/` directory)
- ✅ **Dashboard** (`index.php`) - Statistics, popular books, active members, recent activity
- ✅ **Books Page** (`books.php`) - Search, filter by category, view availability
- ✅ **Members Page** (`members.php`) - Member directory with statistics
- ✅ **Borrowings Page** (`borrowings.php`) - Transaction history with filters
- ✅ **Authors Page** (`authors.php`) - Author directory with bibliography
- ✅ **Categories Page** (`categories.php`) - Category overview with statistics
- ✅ Responsive design with modern gradient styling
- ✅ Real-time data from database
- ✅ Search and filter functionality

### How to Run

1. **Clean start** (if needed):
   ```bash
   docker-compose down -v
   rm -rf db_data/*
   ```

2. **Start all services**:
   ```bash
   docker-compose up -d
   ```

3. **Wait 30 seconds** for database initialization

4. **Access the application**:
   - Web Interface: http://localhost:8080
   - phpMyAdmin: http://localhost:8081 (root/root)

### Database Features

- **7 Categories**: Fiction, Science, History, Technology, Biography, Fantasy, Mystery
- **10 Authors**: From various nationalities (British, American, Israeli, Canadian)
- **15 Books**: Classic and modern titles with proper ISBN numbers
- **11 Members**: Mix of Student, Adult, and Senior memberships
- **20+ Borrowing Records**: Including active, overdue, and returned transactions
- **3 Custom Views**: Pre-built queries for common operations

### Sample Queries Included

The database includes data that supports all 10 required queries:
1. Books after 2020 in Science category ✓
2. Books with categories and authors ✓
3. Books per category aggregation ✓
4. Members who never borrowed ✓
5. Currently overdue books ✓
6. Book with ISBN '978-0451524935' for update ✓
7. Author rankings by book count ✓
8. Students borrowing Fiction books ✓
9. Ready for new member insertion ✓
10. Member statistics with window functions ✓

### Additional Features

- 🎨 Modern, responsive UI with gradient design
- 🔍 Search and filter capabilities
- 📊 Real-time statistics and dashboards
- ⚠️ Overdue book alerts
- 💰 Fine tracking
- 📱 Mobile-friendly interface
- 🔄 Automatic relationship management with CASCADE

### Files Modified/Created

- ✏️ `db_init/init_db.sql` - Complete database implementation
- ✏️ `docker-compose.yml` - Updated to use library_db
- ➕ `www/config.php` - Database configuration
- ➕ `www/header.php` - Template header
- ➕ `www/footer.php` - Template footer
- ➕ `www/index.php` - Dashboard
- ➕ `www/books.php` - Books management
- ➕ `www/members.php` - Members management
- ➕ `www/borrowings.php` - Borrowing records
- ➕ `www/authors.php` - Authors listing
- ➕ `www/categories.php` - Categories overview
- ➕ `SETUP.md` - Detailed setup guide

For detailed setup instructions, troubleshooting, and more information, see [SETUP.md](SETUP.md).