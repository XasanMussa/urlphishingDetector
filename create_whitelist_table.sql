-- Create whitelist table for storing safe domains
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

-- Add a comment to describe the table
ALTER TABLE domain_whitelist COMMENT = 'Table to store domains that have been marked as safe/whitelisted';

-- Optional: Insert some example safe domains
-- INSERT INTO domain_whitelist (domain, reason, added_by) VALUES 
-- ('google.com', 'Legitimate search engine', 'system'),
-- ('microsoft.com', 'Legitimate software company', 'system'),
-- ('github.com', 'Legitimate code hosting platform', 'system');
