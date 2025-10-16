-- Database Schema Visualization
-- Library Management System

/*
┌─────────────────────────────────────────────────────────────────────────────┐
│                     LIBRARY MANAGEMENT SYSTEM - ERD                          │
└─────────────────────────────────────────────────────────────────────────────┘

┌──────────────────┐         ┌──────────────────┐         ┌──────────────────┐
│    CATEGORIES    │         │    BOOK_AUTHORS  │         │     AUTHORS      │
├──────────────────┤         ├──────────────────┤         ├──────────────────┤
│ PK category_id   │         │ PK,FK book_id    │         │ PK author_id     │
│    category_name │         │ PK,FK author_id  │         │    author_name   │
│    description   │         └──────────────────┘         │    nationality   │
└──────────────────┘                  │                   └──────────────────┘
         │                            │                            │
         │ 1                          │                            │ 1
         │                            │                            │
         │                            │ M                      M   │
         │                       ┌────┴─────────────────────────┐ │
         │                       │                              │ │
         │ M                     │                              │ │
         │                       ▼                              ▼ │
┌────────▼──────────┐       ┌────────────────────────────────────┐
│      BOOKS        │       │           JUNCTION TABLE           │
├───────────────────┤       │   (many-to-many relationship)      │
│ PK book_id        │       └────────────────────────────────────┘
│    isbn           │
│    title          │
│    pub_year       │ 1
│ FK category_id    │
│    total_copies   │
│    available      │
└───────────────────┘
         │
         │ M
         │
         │
         │
         ▼
┌──────────────────┐        ┌──────────────────┐
│   BORROWINGS     │        │     MEMBERS      │
├──────────────────┤        ├──────────────────┤
│ PK borrowing_id  │        │ PK member_id     │
│ FK member_id     │◄──────│    first_name    │
│ FK book_id       │    M:1 │    last_name     │
│    borrow_date   │        │    email         │
│    due_date      │        │    membership    │
│    return_date   │        │    join_date     │
│    renewal_count │        │    phone         │
│    fine_amount   │        └──────────────────┘
└──────────────────┘


RELATIONSHIPS:
═══════════════
1. categories (1) ──< books (M)
   - One category has many books
   - Each book belongs to one category

2. books (M) >──< authors (M) via book_authors
   - Many-to-many: Books can have multiple authors
   - Authors can write multiple books
   - Junction table: book_authors

3. members (1) ──< borrowings (M)
   - One member can have many borrowings
   - Each borrowing belongs to one member

4. books (1) ──< borrowings (M)
   - One book can have many borrowing records
   - Each borrowing is for one book


SAMPLE DATA OVERVIEW:
═══════════════════════

CATEGORIES (7):
├── Fiction
├── Science
├── History
├── Technology
├── Biography
├── Fantasy
└── Mystery

AUTHORS (10):
├── George Orwell (British)
├── J.K. Rowling (British)
├── Isaac Asimov (American)
├── Stephen Hawking (British)
├── Yuval Noah Harari (Israeli)
└── ... 5 more

BOOKS (15):
├── "1984" (1949) - Fiction
├── "Harry Potter and the Sorcerer's Stone" (1997) - Fantasy
├── "Foundation" (1951) - Science
├── "A Brief History of Time" (1988) - Science
├── "Sapiens" (2011) - History
└── ... 10 more

MEMBERS (11):
├── John Smith (Adult) - joined 2023-01-15
├── Emily Johnson (Student) - joined 2023-03-20
├── Michael Williams (Senior) - joined 2022-11-10
└── ... 8 more

BORROWINGS (20+):
├── Active borrowings (not returned)
├── Overdue borrowings (past due date)
├── Returned borrowings (completed)
└── Various dates from 2024-08 to 2024-10


VIEWS CREATED:
═══════════════

1. vw_books_full_info
   - Complete book information with authors and categories
   - Used for: Books listing page

2. vw_current_borrowings
   - All unreturned books with member details
   - Used for: Active borrowings, overdue tracking

3. vw_member_statistics
   - Member borrowing statistics
   - Used for: Dashboard, member analytics


KEY CONSTRAINTS:
═══════════════

PRIMARY KEYS:
- All tables have auto-increment INT primary keys
- book_authors uses composite PK (book_id, author_id)

FOREIGN KEYS:
- All FKs have ON DELETE CASCADE
- Maintains referential integrity
- Automatic cleanup of related records

UNIQUE CONSTRAINTS:
- books.isbn (unique across all books)
- categories.category_name (no duplicate categories)
- members.email (unique email addresses)

NOT NULL:
- All primary keys
- Core fields (names, dates, titles)
- Required relationships (member_id, book_id in borrowings)

CHECK/ENUM:
- membership_type ENUM('Student', 'Adult', 'Senior')
- Fine amounts DECIMAL(8,2) DEFAULT 0.00


INDEXING STRATEGY:
═══════════════════

Automatic indexes on:
- All primary keys
- All foreign keys
- UNIQUE constraints (isbn, email, category_name)

Recommended additional indexes for queries:
- borrowings(return_date) - for finding active/overdue
- borrowings(due_date) - for overdue calculations
- books(publication_year) - for year-based searches


SQL OPERATIONS SUPPORTED:
═══════════════════════════

✓ SELECT with WHERE clauses
✓ JOINs (INNER, LEFT, multiple tables)
✓ GROUP BY with aggregations (COUNT, SUM, AVG)
✓ Subqueries and IN clauses
✓ Date functions (CURDATE, DATEDIFF, DATE_SUB)
✓ UPDATE operations
✓ INSERT operations
✓ Window functions (RANK, PARTITION BY)
✓ Complex multi-condition queries
✓ Views for reusable queries
*/
