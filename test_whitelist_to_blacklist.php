<?php
/**
 * Test Whitelist to Blacklist Functionality
 * This script tests moving domains from whitelist to blacklist
 */

// Include the database configuration
require_once __DIR__ . '/backend/config/Database.php';
require_once __DIR__ . '/backend/models/DomainWhitelist.php';
require_once __DIR__ . '/backend/models/DomainBlacklist.php';

use App\Models\DomainWhitelist;
use App\Models\DomainBlacklist;

echo "Testing Whitelist to Blacklist Functionality\n";
echo "============================================\n\n";

try {
    $whitelist = new DomainWhitelist();
    $blacklist = new DomainBlacklist();
    
    // Test 1: Add a domain to whitelist first
    echo "Test 1: Adding domain to whitelist\n";
    $testDomain = 'test-move-domain.com';
    $result = $whitelist->addDomain($testDomain, 'Test move functionality', 'test_user');
    
    if ($result) {
        echo "✅ Successfully added '$testDomain' to whitelist\n";
    } else {
        echo "❌ Failed to add '$testDomain' to whitelist\n";
        exit;
    }
    
    // Test 2: Verify domain is in whitelist
    echo "\nTest 2: Verifying domain is in whitelist\n";
    $isWhitelisted = $whitelist->isWhitelisted($testDomain);
    
    if ($isWhitelisted) {
        echo "✅ Domain '$testDomain' is correctly whitelisted\n";
    } else {
        echo "❌ Domain '$testDomain' is not whitelisted\n";
        exit;
    }
    
    // Test 3: Move domain from whitelist to blacklist
    echo "\nTest 3: Moving domain from whitelist to blacklist\n";
    $moveResult = $whitelist->moveFromWhitelistToBlacklist($testDomain, 'Test move to blacklist', 'test_user');
    
    if ($moveResult) {
        echo "✅ Successfully moved '$testDomain' from whitelist to blacklist\n";
    } else {
        echo "❌ Failed to move '$testDomain' from whitelist to blacklist\n";
        exit;
    }
    
    // Test 4: Verify domain is no longer in whitelist
    echo "\nTest 4: Verifying domain is no longer in whitelist\n";
    $isWhitelisted = $whitelist->isWhitelisted($testDomain);
    
    if (!$isWhitelisted) {
        echo "✅ Domain '$testDomain' is correctly removed from whitelist\n";
    } else {
        echo "❌ Domain '$testDomain' is still in whitelist\n";
    }
    
    // Test 5: Verify domain is now in blacklist
    echo "\nTest 5: Verifying domain is now in blacklist\n";
    $isBlacklisted = $blacklist->isBlacklisted($testDomain);
    
    if ($isBlacklisted) {
        echo "✅ Domain '$testDomain' is correctly added to blacklist\n";
    } else {
        echo "❌ Domain '$testDomain' is not in blacklist\n";
    }
    
    // Test 6: Clean up - remove from blacklist
    echo "\nTest 6: Cleaning up - removing from blacklist\n";
    $blacklistDomains = $blacklist->getAllDomains();
    $domainToDelete = null;
    
    foreach ($blacklistDomains as $domain) {
        if ($domain['domain'] === $testDomain) {
            $domainToDelete = $domain;
            break;
        }
    }
    
    if ($domainToDelete) {
        $deleteResult = $blacklist->deleteDomain($domainToDelete['id']);
        if ($deleteResult) {
            echo "✅ Successfully cleaned up test domain from blacklist\n";
        } else {
            echo "❌ Failed to clean up test domain from blacklist\n";
        }
    } else {
        echo "⚠️  Test domain not found in blacklist for cleanup\n";
    }
    
    echo "\nWhitelist to Blacklist functionality test completed!\n";
    
} catch (Exception $e) {
    echo "❌ Error during testing: " . $e->getMessage() . "\n";
    echo "Stack trace:\n" . $e->getTraceAsString() . "\n";
}
?>
