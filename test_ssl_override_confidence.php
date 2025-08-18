<?php
// Test script to demonstrate SSL override functionality with 60% confidence score
require_once __DIR__ . '/vendor/autoload.php';
require_once __DIR__ . '/backend/models/URLScan.php';

use App\Models\URLScan;

// Create URLScan instance
$urlScan = new URLScan();

echo "Testing SSL Override Functionality with 60% Confidence Score\n";
echo "============================================================\n\n";

// Test URLs that should trigger SSL override
$testUrls = [
    "https://legitimate-new-business.com/login",  // Should trigger SSL override
    "https://secure-startup.com/verify-account",  // Should trigger SSL override
    "https://trusted-company.net/secure-login",   // Should trigger SSL override
    "https://new-legitimate-site.org/account",    // Should trigger SSL override
];

foreach ($testUrls as $url) {
    echo "Testing URL: $url\n";
    echo "----------------------------------------\n";
    
    try {
        // Perform scan
        $scanResult = $urlScan->scanURL($url, null, false, true); // testMode = true
        
        if ($scanResult) {
            echo "Scan completed successfully!\n\n";
            
            // Display basic scan info
            echo "URL: " . ($scanResult['url'] ?? 'N/A') . "\n";
            echo "Domain: " . ($scanResult['domain'] ?? 'N/A') . "\n";
            echo "Is Phishing: " . ($scanResult['is_phishing'] ? 'Yes' : 'No') . "\n";
            echo "Confidence Score: " . ($scanResult['confidence_score'] ?? 'N/A') . "%\n";
            echo "Status: " . ($scanResult['status'] ?? 'N/A') . "\n\n";
            
            // Check if SSL override occurred
            $phishingResult = $scanResult['phishing_result'] ?? '';
            if (is_array($phishingResult) && isset($phishingResult['ssl_override']) && $phishingResult['ssl_override']) {
                echo "🎉 SSL OVERRIDE DETECTED!\n";
                echo "SSL Score: " . ($phishingResult['ssl_score'] ?? 'N/A') . "/50\n";
                echo "Confidence Score: " . ($scanResult['confidence_score'] ?? 'N/A') . "% (Should be 60%)\n\n";
            }
            
            // Display expert analysis
            if (isset($scanResult['expert_analysis'])) {
                echo "Expert Analysis:\n";
                echo "================\n";
                echo $scanResult['expert_analysis'] . "\n\n";
            }
            
            // Display features
            if (isset($scanResult['features'])) {
                echo "Detected Features:\n";
                echo "==================\n";
                foreach ($scanResult['features'] as $key => $value) {
                    if (in_array($key, ['Contains IP Address', 'Contains Special Chars', 'Contains Random String', 'Suspicious Words', 'Contains Brand Name', 'Uses HTTPS'])) {
                        echo "$key: $value\n";
                    }
                }
            }
            
        } else {
            echo "Scan failed or returned null result.\n";
        }
        
    } catch (Exception $e) {
        echo "Error during scan: " . $e->getMessage() . "\n";
    }
    
    echo "\n" . str_repeat("=", 60) . "\n\n";
}

echo "Test completed!\n";
echo "Expected behavior:\n";
echo "- URLs with suspicious features but good SSL should get 60% confidence\n";
echo "- Expert analysis should mention 'SSL Override Applied'\n";
echo "- Final verdict should be 'SAFE (SSL Override)'\n";
?>
