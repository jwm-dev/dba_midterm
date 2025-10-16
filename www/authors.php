<?php
require_once 'config.php';
$pageTitle = 'Authors - Library Management System';
include 'header.php';

$conn = getDBConnection();

// Get authors with book count
$authors = $conn->query("
    SELECT 
        a.author_id,
        a.author_name,
        a.nationality,
        COUNT(DISTINCT ba.book_id) AS book_count,
        GROUP_CONCAT(DISTINCT b.title ORDER BY b.title SEPARATOR '|') AS books
    FROM authors a
    LEFT JOIN book_authors ba ON a.author_id = ba.author_id
    LEFT JOIN books b ON ba.book_id = b.book_id
    GROUP BY a.author_id, a.author_name, a.nationality
    ORDER BY book_count DESC, a.author_name
");
?>

<h2 class="section-title">✍️ Authors</h2>

<div class="alert alert-info">
    <strong>ℹ️ Info:</strong> Browse all authors in our collection and see their published works available in the library.
</div>

<table>
    <thead>
        <tr>
            <th>Author Name</th>
            <th>Nationality</th>
            <th>Books in Collection</th>
            <th>Titles</th>
        </tr>
    </thead>
    <tbody>
        <?php while ($author = $authors->fetch_assoc()): ?>
        <tr>
            <td><strong><?php echo htmlspecialchars($author['author_name']); ?></strong></td>
            <td><?php echo htmlspecialchars($author['nationality'] ?? 'Unknown'); ?></td>
            <td>
                <span class="badge badge-borrowed">
                    <?php echo $author['book_count']; ?> <?php echo $author['book_count'] == 1 ? 'book' : 'books'; ?>
                </span>
            </td>
            <td>
                <?php 
                if ($author['books']) {
                    $books = explode('|', $author['books']);
                    foreach ($books as $book) {
                        echo '<div style="margin: 5px 0;">📖 ' . htmlspecialchars($book) . '</div>';
                    }
                } else {
                    echo '<em style="color: #6c757d;">No books yet</em>';
                }
                ?>
            </td>
        </tr>
        <?php endwhile; ?>
    </tbody>
</table>

<?php
$conn->close();
include 'footer.php';
?>
