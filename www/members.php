<?php
require_once 'config.php';
$pageTitle = 'Members - Library Management System';
include 'header.php';

$conn = getDBConnection();

// Get member statistics
$members = $conn->query("
    SELECT 
        m.member_id,
        CONCAT(m.first_name, ' ', m.last_name) AS member_name,
        m.email,
        m.phone,
        m.membership_type,
        m.join_date,
        COUNT(br.borrowing_id) AS total_borrowed,
        COUNT(CASE WHEN br.return_date IS NULL THEN 1 END) AS currently_borrowed,
        SUM(br.fine_amount) AS total_fines
    FROM members m
    LEFT JOIN borrowings br ON m.member_id = br.member_id
    GROUP BY m.member_id, m.first_name, m.last_name, m.email, m.phone, m.membership_type, m.join_date
    ORDER BY m.last_name, m.first_name
");

// Get membership type distribution
$type_stats = $conn->query("
    SELECT 
        membership_type,
        COUNT(*) as count
    FROM members
    GROUP BY membership_type
");
?>

<h2 class="section-title">👥 Library Members</h2>

<div class="stats-grid" style="grid-template-columns: repeat(3, 1fr); margin-bottom: 30px;">
    <?php while ($stat = $type_stats->fetch_assoc()): ?>
    <div class="stat-card">
        <h3><?php echo $stat['membership_type']; ?> Members</h3>
        <div class="number"><?php echo $stat['count']; ?></div>
    </div>
    <?php endwhile; ?>
</div>

<table>
    <thead>
        <tr>
            <th>Member Name</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Type</th>
            <th>Join Date</th>
            <th>Books Borrowed</th>
            <th>Currently Out</th>
            <th>Total Fines</th>
        </tr>
    </thead>
    <tbody>
        <?php while ($member = $members->fetch_assoc()): ?>
        <tr>
            <td><strong><?php echo htmlspecialchars($member['member_name']); ?></strong></td>
            <td><?php echo htmlspecialchars($member['email']); ?></td>
            <td><?php echo htmlspecialchars($member['phone'] ?? 'N/A'); ?></td>
            <td>
                <span class="badge badge-<?php echo strtolower($member['membership_type']); ?>">
                    <?php echo $member['membership_type']; ?>
                </span>
            </td>
            <td><?php echo formatDate($member['join_date']); ?></td>
            <td><?php echo $member['total_borrowed']; ?></td>
            <td>
                <?php if ($member['currently_borrowed'] > 0): ?>
                    <span class="badge badge-borrowed"><?php echo $member['currently_borrowed']; ?></span>
                <?php else: ?>
                    <span class="badge badge-available">0</span>
                <?php endif; ?>
            </td>
            <td>
                <?php if ($member['total_fines'] > 0): ?>
                    <span style="color: #c62828; font-weight: bold;">$<?php echo number_format($member['total_fines'], 2); ?></span>
                <?php else: ?>
                    $0.00
                <?php endif; ?>
            </td>
        </tr>
        <?php endwhile; ?>
    </tbody>
</table>

<?php
$conn->close();
include 'footer.php';
?>
