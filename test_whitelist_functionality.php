<?php
/**
 * Test Whitelist Functionality
 * This script tests the whitelist functionality for the URL phishing detection system
 */

// Include the database configuration
require_once __DIR__ . '/backend/config/Database.php';
require_once __DIR__ . '/backend/models/DomainWhitelist.php';

use App\Models\DomainWhitelist;

echo "Testing Whitelist Functionality\n";
echo "===============================\n\n";

try {
    $whitelist = new DomainWhitelist();
    
    // Test 1: Add a domain to whitelist
    echo "Test 1: Adding domain to whitelist\n";
    $testDomain = 'test-safe-domain.com';
    $result = $whitelist->addDomain($testDomain, 'Test whitelist functionality', 'test_user');
    
    if ($result) {
        echo "✅ Successfully added '$testDomain' to whitelist\n";
    } else {
        echo "❌ Failed to add '$testDomain' to whitelist\n";
    }
    
    // Test 2: Check if domain is whitelisted
    echo "\nTest 2: Checking if domain is whitelisted\n";
    $isWhitelisted = $whitelist->isWhitelisted($testDomain);
    
    if ($isWhitelisted) {
        echo "✅ Domain '$testDomain' is correctly whitelisted\n";
    } else {
        echo "❌ Domain '$testDomain' is not whitelisted\n";
    }
    
    // Test 3: Get all whitelisted domains
    echo "\nTest 3: Getting all whitelisted domains\n";
    $allDomains = $whitelist->getAllDomains();
    echo "Total whitelisted domains: " . count($allDomains) . "\n";
    
    if (count($allDomains) > 0) {
        echo "✅ Successfully retrieved whitelisted domains\n";
        foreach ($allDomains as $domain) {
            echo "  - {$domain['domain']} (added by: {$domain['added_by']})\n";
        }
    } else {
        echo "❌ No whitelisted domains found\n";
    }
    
    // Test 4: Try to add duplicate domain
    echo "\nTest 4: Testing duplicate domain addition\n";
    try {
        $result = $whitelist->addDomain($testDomain, 'Duplicate test', 'test_user');
        echo "❌ Should have failed for duplicate domain\n";
    } catch (Exception $e) {
        echo "✅ Correctly prevented duplicate domain: " . $e->getMessage() . "\n";
    }
    
    // Test 5: Delete domain from whitelist
    echo "\nTest 5: Deleting domain from whitelist\n";
    $domains = $whitelist->getAllDomains();
    if (!empty($domains)) {
        $firstDomain = $domains[0];
        $deleteResult = $whitelist->deleteDomain($firstDomain['id']);
        
        if ($deleteResult) {
            echo "✅ Successfully deleted domain '{$firstDomain['domain']}' from whitelist\n";
        } else {
            echo "❌ Failed to delete domain '{$firstDomain['domain']}' from whitelist\n";
        }
    } else {
        echo "⚠️  No domains to delete\n";
    }
    
    echo "\nWhitelist functionality test completed!\n";
    
} catch (Exception $e) {
    echo "❌ Error during testing: " . $e->getMessage() . "\n";
    echo "Stack trace:\n" . $e->getTraceAsString() . "\n";
}
?>
