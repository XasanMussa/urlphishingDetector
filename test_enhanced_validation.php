<?php
// Test script to verify enhanced URL validation with SSL certificate analysis
require_once __DIR__ . '/vendor/autoload.php';
require_once __DIR__ . '/backend/models/URLScan.php';

use App\Models\URLScan;

// Create URLScan instance
$urlScan = new URLScan();

// Test cases
$testUrls = [
    'https://jowhar.com', // Should now be detected as safe due to SSL analysis
    'https://google.com', // Known legitimate domain
    'https://192.168.1.1/login.php', // Clearly phishing (IP address)
    'https://paypal-secure-login.weebly.com', // Suspicious subdomain on free host
    'https://amazon.com', // Known legitimate domain
];

echo "Testing Enhanced URL Validation with SSL Certificate Analysis\n";
echo "============================================================\n\n";

foreach ($testUrls as $url) {
    echo "Testing URL: {$url}\n";
    echo "----------------------------------------\n";
    
    try {
        // Perform scan
        $scanResult = $urlScan->scanURL($url, 1, false, true); // testMode = true
        
        if ($scanResult) {
            echo "Result: " . ($scanResult['is_phishing'] ? '🚨 PHISHING' : '✅ SAFE') . "\n";
            echo "Confidence Score: " . ($scanResult['confidence_score'] ?? 'N/A') . "%\n";
            echo "Status: " . ($scanResult['status'] ?? 'N/A') . "\n\n";
            
            // Display expert analysis
            if (isset($scanResult['expert_analysis'])) {
                echo "Expert Analysis:\n";
                echo "================\n";
                echo $scanResult['expert_analysis'] . "\n";
            }
            
            // Display key features
            if (isset($scanResult['features'])) {
                echo "\nKey Features:\n";
                echo "=============\n";
                $keyFeatures = [
                    'Uses HTTPS', 'Contains IP Address', 'Contains Special Chars',
                    'Contains Random String', 'Suspicious Words', 'Brand Name Count'
                ];
                
                foreach ($keyFeatures as $feature) {
                    if (isset($scanResult['features'][$feature])) {
                        echo "{$feature}: " . $scanResult['features'][$feature] . "\n";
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
?>
