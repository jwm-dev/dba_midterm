<?php
require_once 'config.php';
$pageTitle = 'Borrowings - Library Management System';
include 'header.php';

$conn = getDBConnection();

// Get filter
$status_filter = isset($_GET['status']) ? $_GET['status'] : 'all';

// Build query based on filter
$query = "
    SELECT 
        br.borrowing_id,
        CONCAT(m.first_name, ' ', m.last_name) AS member_name,
        m.membership_type,
        m.email,
        b.title AS book_title,
        b.isbn,
        br.borrow_date,
        br.due_date,
        br.return_date,
        br.renewal_count,
        br.fine_amount,
        DATEDIFF(CURDATE(), br.due_date) AS days_overdue
    FROM borrowings br
    JOIN members m ON br.member_id = m.member_id
    JOIN books b ON br.book_id = b.book_id
";

switch ($status_filter) {
    case 'active':
        $query .= " WHERE br.return_date IS NULL";
        break;
    case 'overdue':
        $query .= " WHERE br.return_date IS NULL AND br.due_date < CURDATE()";
        break;
    case 'returned':
        $query .= " WHERE br.return_date IS NOT NULL";
        break;
    default:
        // all - no filter
        break;
}

$query .= " ORDER BY br.borrow_date DESC";

$borrowings = $conn->query($query);

// Get statistics
$stats = [];
$result = $conn->query("SELECT COUNT(*) as count FROM borrowings WHERE return_date IS NULL");
$stats['active'] = $result->fetch_assoc()['count'];

$result = $conn->query("SELECT COUNT(*) as count FROM borrowings WHERE return_date IS NULL AND due_date < CURDATE()");
$stats['overdue'] = $result->fetch_assoc()['count'];

$result = $conn->query("SELECT COUNT(*) as count FROM borrowings WHERE return_date IS NOT NULL");
$stats['returned'] = $result->fetch_assoc()['count'];

$result = $conn->query("SELECT SUM(fine_amount) as total FROM borrowings");
$stats['total_fines'] = $result->fetch_assoc()['total'] ?? 0;
?>

<h2 class="section-title">📝 Borrowing Records</h2>

<?php if ($stats['overdue'] > 0): ?>
<div class="alert alert-warning">
    <strong>⚠️ Attention:</strong> There are <?php echo $stats['overdue']; ?> overdue borrowings requiring immediate action!
</div>
<?php endif; ?>

<div class="stats-grid" style="grid-template-columns: repeat(4, 1fr); margin-bottom: 30px;">
    <div class="stat-card">
        <h3>Active Borrowings</h3>
        <div class="number"><?php echo $stats['active']; ?></div>
    </div>
    <div class="stat-card">
        <h3>Overdue</h3>
        <div class="number"><?php echo $stats['overdue']; ?></div>
    </div>
    <div class="stat-card">
        <h3>Returned</h3>
        <div class="number"><?php echo $stats['returned']; ?></div>
    </div>
    <div class="stat-card">
        <h3>Total Fines</h3>
        <div class="number">$<?php echo number_format($stats['total_fines'], 2); ?></div>
    </div>
</div>

<div style="margin-bottom: 20px;">
    <strong>Filter by Status:</strong>
    <a href="?status=all" class="badge <?php echo $status_filter == 'all' ? 'badge-borrowed' : 'badge-available'; ?>" 
       style="text-decoration: none; margin: 0 5px; cursor: pointer;">All</a>
    <a href="?status=active" class="badge <?php echo $status_filter == 'active' ? 'badge-borrowed' : 'badge-available'; ?>" 
       style="text-decoration: none; margin: 0 5px; cursor: pointer;">Active</a>
    <a href="?status=overdue" class="badge <?php echo $status_filter == 'overdue' ? 'badge-overdue' : 'badge-available'; ?>" 
       style="text-decoration: none; margin: 0 5px; cursor: pointer;">Overdue</a>
    <a href="?status=returned" class="badge <?php echo $status_filter == 'returned' ? 'badge-available' : 'badge-available'; ?>" 
       style="text-decoration: none; margin: 0 5px; cursor: pointer;">Returned</a>
</div>

<table>
    <thead>
        <tr>
            <th>ID</th>
            <th>Member</th>
            <th>Type</th>
            <th>Book</th>
            <th>Borrow Date</th>
            <th>Due Date</th>
            <th>Return Date</th>
            <th>Status</th>
            <th>Fine</th>
        </tr>
    </thead>
    <tbody>
        <?php if ($borrowings->num_rows > 0): ?>
            <?php while ($borrowing = $borrowings->fetch_assoc()): ?>
            <?php
            $status = 'Returned';
            $statusClass = 'available';
            
            if ($borrowing['return_date'] === null) {
                if ($borrowing['days_overdue'] > 0) {
                    $status = 'Overdue (' . $borrowing['days_overdue'] . ' days)';
                    $statusClass = 'overdue';
                } else {
                    $status = 'Active';
                    $statusClass = 'borrowed';
                }
            }
            ?>
            <tr>
                <td><?php echo $borrowing['borrowing_id']; ?></td>
                <td>
                    <strong><?php echo htmlspecialchars($borrowing['member_name']); ?></strong><br>
                    <small style="color: #6c757d;"><?php echo htmlspecialchars($borrowing['email']); ?></small>
                </td>
                <td>
                    <span class="badge badge-<?php echo strtolower($borrowing['membership_type']); ?>">
                        <?php echo $borrowing['membership_type']; ?>
                    </span>
                </td>
                <td>
                    <strong><?php echo htmlspecialchars($borrowing['book_title']); ?></strong><br>
                    <small style="color: #6c757d;">ISBN: <?php echo htmlspecialchars($borrowing['isbn']); ?></small>
                </td>
                <td><?php echo formatDate($borrowing['borrow_date']); ?></td>
                <td><?php echo formatDate($borrowing['due_date']); ?></td>
                <td><?php echo formatDate($borrowing['return_date']); ?></td>
                <td>
                    <span class="badge badge-<?php echo $statusClass; ?>">
                        <?php echo $status; ?>
                    </span>
                    <?php if ($borrowing['renewal_count'] > 0): ?>
                        <br><small>Renewed: <?php echo $borrowing['renewal_count']; ?>x</small>
                    <?php endif; ?>
                </td>
                <td>
                    <?php if ($borrowing['fine_amount'] > 0): ?>
                        <strong style="color: #c62828;">$<?php echo number_format($borrowing['fine_amount'], 2); ?></strong>
                    <?php else: ?>
                        $0.00
                    <?php endif; ?>
                </td>
            </tr>
            <?php endwhile; ?>
        <?php else: ?>
            <tr>
                <td colspan="9" style="text-align: center; padding: 30px; color: #6c757d;">
                    No borrowing records found.
                </td>
            </tr>
        <?php endif; ?>
    </tbody>
</table>

<?php
$conn->close();
include 'footer.php';
?>
