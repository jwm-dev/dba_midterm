<?php
require_once 'config.php';
$pageTitle = 'Dashboard - Library Management System';
include 'header.php';

$conn = getDBConnection();

// Get statistics
$stats = [];

// Total books
$result = $conn->query("SELECT COUNT(*) as total, SUM(total_copies) as copies, SUM(available_copies) as available FROM books");
$stats['books'] = $result->fetch_assoc();

// Total members
$result = $conn->query("SELECT COUNT(*) as total FROM members");
$stats['members'] = $result->fetch_assoc()['total'];

// Current borrowings
$result = $conn->query("SELECT COUNT(*) as total FROM borrowings WHERE return_date IS NULL");
$stats['current_borrowings'] = $result->fetch_assoc()['total'];

// Overdue books
$result = $conn->query("SELECT COUNT(*) as total FROM borrowings WHERE return_date IS NULL AND due_date < CURDATE()");
$stats['overdue'] = $result->fetch_assoc()['total'];

// Categories
$result = $conn->query("SELECT COUNT(*) as total FROM categories");
$stats['categories'] = $result->fetch_assoc()['total'];

// Authors
$result = $conn->query("SELECT COUNT(*) as total FROM authors");
$stats['authors'] = $result->fetch_assoc()['total'];

// Recent borrowings
$recent_borrowings = $conn->query("
    SELECT 
        br.borrowing_id,
        CONCAT(m.first_name, ' ', m.last_name) AS member_name,
        b.title AS book_title,
        br.borrow_date,
        br.due_date,
        br.return_date,
        CASE 
            WHEN br.return_date IS NOT NULL THEN 'Returned'
            WHEN br.due_date < CURDATE() THEN 'Overdue'
            ELSE 'Active'
        END as status
    FROM borrowings br
    JOIN members m ON br.member_id = m.member_id
    JOIN books b ON br.book_id = b.book_id
    ORDER BY br.borrow_date DESC
    LIMIT 10
");

// Popular books (most borrowed)
$popular_books = $conn->query("
    SELECT 
        b.title,
        b.isbn,
        COUNT(br.borrowing_id) as borrow_count
    FROM books b
    LEFT JOIN borrowings br ON b.book_id = br.book_id
    GROUP BY b.book_id, b.title, b.isbn
    ORDER BY borrow_count DESC
    LIMIT 5
");

// Member activity
$active_members = $conn->query("
    SELECT 
        CONCAT(m.first_name, ' ', m.last_name) AS member_name,
        m.membership_type,
        COUNT(br.borrowing_id) as books_borrowed
    FROM members m
    LEFT JOIN borrowings br ON m.member_id = br.member_id
    GROUP BY m.member_id, m.first_name, m.last_name, m.membership_type
    ORDER BY books_borrowed DESC
    LIMIT 5
");
?>

<h2 class="section-title">📊 Dashboard Overview</h2>

<?php if ($stats['overdue'] > 0): ?>
<div class="alert alert-warning">
    <strong>⚠️ Alert:</strong> There are <?php echo $stats['overdue']; ?> overdue books that need attention!
</div>
<?php endif; ?>

<div class="stats-grid">
    <div class="stat-card">
        <h3>Total Books</h3>
        <div class="number"><?php echo number_format($stats['books']['total']); ?></div>
        <p><?php echo number_format($stats['books']['copies']); ?> copies total</p>
    </div>
    
    <div class="stat-card">
        <h3>Available Copies</h3>
        <div class="number"><?php echo number_format($stats['books']['available']); ?></div>
        <p>Ready to borrow</p>
    </div>
    
    <div class="stat-card">
        <h3>Total Members</h3>
        <div class="number"><?php echo number_format($stats['members']); ?></div>
        <p>Registered users</p>
    </div>
    
    <div class="stat-card">
        <h3>Current Borrowings</h3>
        <div class="number"><?php echo number_format($stats['current_borrowings']); ?></div>
        <p><?php echo $stats['overdue']; ?> overdue</p>
    </div>
    
    <div class="stat-card">
        <h3>Categories</h3>
        <div class="number"><?php echo number_format($stats['categories']); ?></div>
        <p>Book categories</p>
    </div>
    
    <div class="stat-card">
        <h3>Authors</h3>
        <div class="number"><?php echo number_format($stats['authors']); ?></div>
        <p>In collection</p>
    </div>
</div>

<h2 class="section-title">📖 Most Popular Books</h2>
<table>
    <thead>
        <tr>
            <th>Title</th>
            <th>ISBN</th>
            <th>Times Borrowed</th>
        </tr>
    </thead>
    <tbody>
        <?php while ($book = $popular_books->fetch_assoc()): ?>
        <tr>
            <td><?php echo htmlspecialchars($book['title']); ?></td>
            <td><?php echo htmlspecialchars($book['isbn']); ?></td>
            <td><strong><?php echo $book['borrow_count']; ?></strong></td>
        </tr>
        <?php endwhile; ?>
    </tbody>
</table>

<h2 class="section-title">👥 Most Active Members</h2>
<table>
    <thead>
        <tr>
            <th>Member Name</th>
            <th>Membership Type</th>
            <th>Books Borrowed</th>
        </tr>
    </thead>
    <tbody>
        <?php while ($member = $active_members->fetch_assoc()): ?>
        <tr>
            <td><?php echo htmlspecialchars($member['member_name']); ?></td>
            <td>
                <span class="badge badge-<?php echo strtolower($member['membership_type']); ?>">
                    <?php echo htmlspecialchars($member['membership_type']); ?>
                </span>
            </td>
            <td><strong><?php echo $member['books_borrowed']; ?></strong></td>
        </tr>
        <?php endwhile; ?>
    </tbody>
</table>

<h2 class="section-title">📝 Recent Borrowing Activity</h2>
<table>
    <thead>
        <tr>
            <th>Member</th>
            <th>Book</th>
            <th>Borrowed</th>
            <th>Due Date</th>
            <th>Status</th>
        </tr>
    </thead>
    <tbody>
        <?php while ($borrowing = $recent_borrowings->fetch_assoc()): ?>
        <tr>
            <td><?php echo htmlspecialchars($borrowing['member_name']); ?></td>
            <td><?php echo htmlspecialchars($borrowing['book_title']); ?></td>
            <td><?php echo formatDate($borrowing['borrow_date']); ?></td>
            <td><?php echo formatDate($borrowing['due_date']); ?></td>
            <td>
                <?php
                $statusClass = 'available';
                if ($borrowing['status'] == 'Overdue') $statusClass = 'overdue';
                elseif ($borrowing['status'] == 'Active') $statusClass = 'borrowed';
                ?>
                <span class="badge badge-<?php echo $statusClass; ?>">
                    <?php echo $borrowing['status']; ?>
                </span>
            </td>
        </tr>
        <?php endwhile; ?>
    </tbody>
</table>

<?php
$conn->close();
include 'footer.php';
?>
