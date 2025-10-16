<?php
require_once 'config.php';
$pageTitle = 'Categories - Library Management System';
include 'header.php';

$conn = getDBConnection();

// Get categories with book count
$categories = $conn->query("
    SELECT 
        c.category_id,
        c.category_name,
        c.description,
        COUNT(b.book_id) AS book_count,
        SUM(b.total_copies) AS total_copies,
        SUM(b.available_copies) AS available_copies
    FROM categories c
    LEFT JOIN books b ON c.category_id = b.category_id
    GROUP BY c.category_id, c.category_name, c.description
    ORDER BY book_count DESC, c.category_name
");
?>

<h2 class="section-title">📑 Book Categories</h2>

<div class="alert alert-info">
    <strong>ℹ️ Info:</strong> Explore our book collection organized by categories.
</div>

<div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 20px; margin-top: 30px;">
    <?php while ($category = $categories->fetch_assoc()): ?>
    <div style="background: white; border-radius: 10px; padding: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); border-left: 5px solid #667eea;">
        <h3 style="color: #667eea; margin-bottom: 10px; font-size: 1.5em;">
            <?php echo htmlspecialchars($category['category_name']); ?>
        </h3>
        <p style="color: #6c757d; margin-bottom: 15px; font-size: 0.95em;">
            <?php echo htmlspecialchars($category['description'] ?? 'No description available'); ?>
        </p>
        <div style="display: flex; justify-content: space-between; margin-top: 15px; padding-top: 15px; border-top: 2px solid #f8f9fa;">
            <div>
                <div style="font-size: 0.85em; color: #6c757d; text-transform: uppercase; letter-spacing: 0.5px;">Books</div>
                <div style="font-size: 1.8em; font-weight: bold; color: #667eea;"><?php echo $category['book_count']; ?></div>
            </div>
            <div>
                <div style="font-size: 0.85em; color: #6c757d; text-transform: uppercase; letter-spacing: 0.5px;">Total Copies</div>
                <div style="font-size: 1.8em; font-weight: bold; color: #764ba2;"><?php echo $category['total_copies'] ?? 0; ?></div>
            </div>
            <div>
                <div style="font-size: 0.85em; color: #6c757d; text-transform: uppercase; letter-spacing: 0.5px;">Available</div>
                <div style="font-size: 1.8em; font-weight: bold; color: #2e7d32;"><?php echo $category['available_copies'] ?? 0; ?></div>
            </div>
        </div>
        <a href="books.php?category=<?php echo urlencode($category['category_name']); ?>" 
           style="display: block; margin-top: 15px; padding: 10px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; text-align: center; text-decoration: none; border-radius: 5px; font-weight: 600;">
            View Books →
        </a>
    </div>
    <?php endwhile; ?>
</div>

<?php
$conn->close();
include 'footer.php';
?>
