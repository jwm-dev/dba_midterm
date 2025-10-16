<?php
require_once 'config.php';
$pageTitle = 'Books - Library Management System';
include 'header.php';

$conn = getDBConnection();

// Handle search
$search = isset($_GET['search']) ? $_GET['search'] : '';
$category_filter = isset($_GET['category']) ? $_GET['category'] : '';

// Build query
$query = "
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
    WHERE 1=1
";

if (!empty($search)) {
    $search_safe = $conn->real_escape_string($search);
    $query .= " AND (b.title LIKE '%$search_safe%' OR b.isbn LIKE '%$search_safe%' OR a.author_name LIKE '%$search_safe%')";
}

if (!empty($category_filter)) {
    $category_safe = $conn->real_escape_string($category_filter);
    $query .= " AND c.category_name = '$category_safe'";
}

$query .= " GROUP BY b.book_id, b.isbn, b.title, b.publication_year, c.category_name, b.total_copies, b.available_copies";
$query .= " ORDER BY b.title";

$books = $conn->query($query);

// Get categories for filter
$categories = $conn->query("SELECT category_name FROM categories ORDER BY category_name");
?>

<h2 class="section-title">📚 Books Collection</h2>

<div class="search-box">
    <form method="GET" action="">
        <input type="text" name="search" placeholder="Search by title, ISBN, or author..." 
               value="<?php echo htmlspecialchars($search); ?>">
        <br><br>
        <label for="category">Filter by Category:</label>
        <select name="category" id="category" onchange="this.form.submit()" 
                style="padding: 10px; border: 2px solid #dee2e6; border-radius: 5px; margin-left: 10px;">
            <option value="">All Categories</option>
            <?php while ($cat = $categories->fetch_assoc()): ?>
                <option value="<?php echo htmlspecialchars($cat['category_name']); ?>" 
                        <?php echo ($category_filter == $cat['category_name']) ? 'selected' : ''; ?>>
                    <?php echo htmlspecialchars($cat['category_name']); ?>
                </option>
            <?php endwhile; ?>
        </select>
        <?php if (!empty($search) || !empty($category_filter)): ?>
            <a href="books.php" style="margin-left: 15px; color: #667eea; text-decoration: none;">Clear filters</a>
        <?php endif; ?>
    </form>
</div>

<table>
    <thead>
        <tr>
            <th>ISBN</th>
            <th>Title</th>
            <th>Author(s)</th>
            <th>Category</th>
            <th>Year</th>
            <th>Total Copies</th>
            <th>Available</th>
            <th>Status</th>
        </tr>
    </thead>
    <tbody>
        <?php if ($books->num_rows > 0): ?>
            <?php while ($book = $books->fetch_assoc()): ?>
            <tr>
                <td><?php echo htmlspecialchars($book['isbn']); ?></td>
                <td><strong><?php echo htmlspecialchars($book['title']); ?></strong></td>
                <td><?php echo htmlspecialchars($book['authors'] ?? 'Unknown'); ?></td>
                <td><?php echo htmlspecialchars($book['category_name'] ?? 'N/A'); ?></td>
                <td><?php echo $book['publication_year']; ?></td>
                <td><?php echo $book['total_copies']; ?></td>
                <td><?php echo $book['available_copies']; ?></td>
                <td>
                    <?php if ($book['available_copies'] > 0): ?>
                        <span class="badge badge-available">Available</span>
                    <?php else: ?>
                        <span class="badge badge-overdue">All Borrowed</span>
                    <?php endif; ?>
                </td>
            </tr>
            <?php endwhile; ?>
        <?php else: ?>
            <tr>
                <td colspan="8" style="text-align: center; padding: 30px; color: #6c757d;">
                    No books found matching your criteria.
                </td>
            </tr>
        <?php endif; ?>
    </tbody>
</table>

<?php
$conn->close();
include 'footer.php';
?>
