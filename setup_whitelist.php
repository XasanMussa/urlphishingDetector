<?php
/**
 * Setup Whitelist Table
 * This script creates the domain_whitelist table in the database
 */

// Include the database configuration
require_once __DIR__ . '/backend/config/Database.php';

try {
    $pdo = App\Config\Database::getDB();
    
    echo "Setting up whitelist table...\n";
    
    // Create whitelist table
    $sql = "
    CREATE TABLE IF NOT EXISTS domain_whitelist (
        id INT AUTO_INCREMENT PRIMARY KEY,
        domain VARCHAR(255) NOT NULL UNIQUE,
        reason TEXT,
        added_by VARCHAR(100) NOT NULL,
        added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
        INDEX idx_domain (domain),
        INDEX idx_added_date (added_date)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
    ";
    
    $pdo->exec($sql);
    echo "✅ Whitelist table created successfully!\n";
    
    // Add table comment
    $commentSql = "ALTER TABLE domain_whitelist COMMENT = 'Table to store domains that have been marked as safe/whitelisted';";
    $pdo->exec($commentSql);
    echo "✅ Table comment added successfully!\n";
    
    // Optional: Insert some example safe domains
    $exampleDomains = [
        ['google.com', 'Legitimate search engine', 'system'],
        ['microsoft.com', 'Legitimate software company', 'system'],
        ['github.com', 'Legitimate code hosting platform', 'system']
    ];
    
    $insertSql = "INSERT IGNORE INTO domain_whitelist (domain, reason, added_by) VALUES (?, ?, ?)";
    $stmt = $pdo->prepare($insertSql);
    
    foreach ($exampleDomains as $domain) {
        $stmt->execute($domain);
    }
    
    echo "✅ Example domains added successfully!\n";
    echo "\nWhitelist setup completed successfully!\n";
    echo "You can now use the whitelist functionality in your application.\n";
    
} catch (PDOException $e) {
    echo "❌ Error setting up whitelist table: " . $e->getMessage() . "\n";
    exit(1);
} catch (Exception $e) {
    echo "❌ Error: " . $e->getMessage() . "\n";
    exit(1);
}
?>
