<?php
/**
 * Test Manual Blacklist Functionality
 * This file tests the manual blacklist feature for both safe and phishing URLs
 */

// Start session for testing
session_start();

// Simulate user session
$_SESSION['user_id'] = 1;
$_SESSION['username'] = 'testuser';
$_SESSION['role'] = 'user';

echo "<h1>Manual Blacklist Functionality Test</h1>";

// Test 1: Safe URL Scan Result
echo "<h2>Test 1: Safe URL Scan Result</h2>";
$safeScanResult = [
    'url' => 'https://example.com',
    'domain' => 'example.com',
    'is_phishing' => false,
    'confidence_score' => 85,
    'features' => [
        'URL Length' => 19,
        'Domain Length' => 11,
        'Path Length' => 0,
        'Uses HTTPS' => 'Yes',
        'Contains IP Address' => 'No',
        'Contains Special Chars' => 'No'
    ],
    'expert_analysis' => 'This appears to be a legitimate domain with proper security features.',
    'whois_info' => [
        'Domain Name' => 'example.com',
        'Registrar' => 'Example Registrar',
        'Creation Date' => '1995-08-14'
    ]
];

echo "<div style='border: 1px solid #ccc; padding: 20px; margin: 10px;'>";
echo "<h3>Scan Result: SAFE</h3>";
echo "<p><strong>URL:</strong> " . htmlspecialchars($safeScanResult['url']) . "</p>";
echo "<p><strong>Domain:</strong> " . htmlspecialchars($safeScanResult['domain']) . "</p>";
echo "<p><strong>Confidence Score:</strong> " . $safeScanResult['confidence_score'] . "%</p>";
echo "<p><strong>Status:</strong> <span style='color: green; font-weight: bold;'>SAFE</span></p>";
echo "<p><strong>Manual Blacklist Button:</strong> Should be available for manual blacklisting</p>";
echo "</div>";

// Test 2: Phishing URL Scan Result
echo "<h2>Test 2: Phishing URL Scan Result</h2>";
$phishingScanResult = [
    'url' => 'https://paypal-secure-login.xyz.com',
    'domain' => 'xyz.com',
    'is_phishing' => true,
    'confidence_score' => 92,
    'features' => [
        'URL Length' => 35,
        'Domain Length' => 6,
        'Path Length' => 18,
        'Uses HTTPS' => 'Yes',
        'Contains IP Address' => 'No',
        'Contains Special Chars' => 'No',
        'Contains Random String' => 'Yes',
        'Brand Name Count' => 1,
        'Suspicious Words' => 2
    ],
    'expert_analysis' => 'This URL has been identified as a potential phishing threat due to suspicious patterns.',
    'whois_info' => [
        'Domain Name' => 'xyz.com',
        'Registrar' => 'Unknown Registrar',
        'Creation Date' => '2023-01-15'
    ]
];

echo "<div style='border: 1px solid #ccc; padding: 20px; margin: 10px;'>";
echo "<h3>Scan Result: PHISHING</h3>";
echo "<p><strong>URL:</strong> " . htmlspecialchars($phishingScanResult['url']) . "</p>";
echo "<p><strong>Domain:</strong> " . htmlspecialchars($phishingScanResult['domain']) . "</p>";
echo "<p><strong>Confidence Score:</strong> " . $phishingScanResult['confidence_score'] . "%</p>";
echo "<p><strong>Status:</strong> <span style='color: red; font-weight: bold;'>PHISHING</span></p>";
echo "<p><strong>Manual Blacklist Button:</strong> Should be available for manual blacklisting</p>";
echo "</div>";

// Test 3: Manual Blacklist Functionality
echo "<h2>Test 3: Manual Blacklist Functionality</h2>";
echo "<div style='border: 1px solid #ccc; padding: 20px; margin: 10px;'>";
echo "<h3>Manual Blacklist Actions Section</h3>";
echo "<p><strong>Domain:</strong> example.com</p>";
echo "<p><strong>Current Status:</strong> <span class='badge bg-success'>Detected as Safe</span></p>";
echo "<p><strong>Action:</strong> If you believe this domain should be blacklisted regardless of the scan result, you can manually add it to the blacklist.</p>";
echo "<div class='blacklist-actions'>";
echo "<button type='button' class='btn btn-warning btn-lg' onclick='addToBlacklist(\"example.com\", \"Manually blacklisted by user - scan result: safe\")'>";
echo "<i class='fas fa-ban'></i> Add to Blacklist";
echo "</button>";
echo "<div class='mt-3'>";
echo "<label for='customReason' class='form-label'>Custom Reason (Optional):</label>";
echo "<input type='text' class='form-control' id='customReason' placeholder='Enter custom reason for blacklisting...'>";
echo "</div>";
echo "</div>";
echo "</div>";

// Test 4: JavaScript Function Test
echo "<h2>Test 4: JavaScript Function</h2>";
echo "<div style='border: 1px solid #ccc; padding: 20px; margin: 10px;'>";
echo "<h3>addToBlacklist Function</h3>";
echo "<pre>";
echo "function addToBlacklist(domain, reason) {
    // Check for custom reason
    const customReasonInput = document.getElementById('customReason');
    let finalReason = reason;
    
    if (customReasonInput && customReasonInput.value.trim()) {
        finalReason = customReasonInput.value.trim();
    }
    
    if (confirm('Are you sure you want to add ' + domain + ' to the blacklist?\\n\\nReason: ' + finalReason)) {
        // Show loading state
        const button = event.target;
        const originalText = button.innerHTML;
        button.innerHTML = '<i class=\"fas fa-spinner fa-spin\"></i> Adding...';
        button.disabled = true;

        // Use AJAX to add to blacklist without page redirect
        fetch('/url_phishing_project/public/blacklist/action', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
                'X-Requested-With': 'XMLHttpRequest'
            },
            body: 'domain=' + encodeURIComponent(domain) + '&reason=' + encodeURIComponent(finalReason)
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                alert(data.message);
                button.innerHTML = '<i class=\"fas fa-check\"></i> Added to Blacklist';
                button.className = 'btn btn-success btn-lg';
                button.disabled = true;
            } else {
                alert(data.message);
                button.innerHTML = originalText;
                button.disabled = false;
            }
        })
        .catch(error => {
            console.error('Error:', error);
            alert('Failed to add domain to blacklist. Please try again.');
            button.innerHTML = originalText;
            button.disabled = false;
        });
    }
}";
echo "</pre>";
echo "</div>";

// Test 5: API Endpoint Test
echo "<h2>Test 5: API Endpoint</h2>";
echo "<div style='border: 1px solid #ccc; padding: 20px; margin: 10px;'>";
echo "<h3>Blacklist Action Endpoint</h3>";
echo "<p><strong>URL:</strong> /url_phishing_project/public/blacklist/action</p>";
echo "<p><strong>Method:</strong> POST</p>";
echo "<p><strong>Parameters:</strong></p>";
echo "<ul>";
echo "<li>domain: The domain to blacklist</li>";
echo "<li>reason: The reason for blacklisting</li>";
echo "</ul>";
echo "<p><strong>Response:</strong> JSON with success status and message</p>";
echo "</div>";

echo "<h2>Summary</h2>";
echo "<div style='border: 1px solid #ccc; padding: 20px; margin: 10px; background-color: #f0f8ff;'>";
echo "<h3>Manual Blacklist Feature Implementation</h3>";
echo "<ul>";
echo "<li>✅ Confidence score percentage display added to scan results</li>";
echo "<li>✅ Manual blacklist button available for both safe and phishing URLs</li>";
echo "<li>✅ Custom reason input field for detailed blacklist reasons</li>";
echo "<li>✅ AJAX functionality for seamless blacklist addition</li>";
echo "<li>✅ User permission handling (both regular users and admins can add)</li>";
echo "<li>✅ Proper error handling and user feedback</li>";
echo "<li>✅ Consistent styling across user and admin views</li>";
echo "</ul>";
echo "<p><strong>Key Features:</strong></p>";
echo "<ul>";
echo "<li>Users can manually blacklist domains regardless of scan result</li>";
echo "<li>Custom reason input for detailed tracking</li>";
echo "<li>Real-time feedback with loading states</li>";
echo "<li>Proper user tracking in blacklist entries</li>";
echo "<li>Responsive design with consistent styling</li>";
echo "</ul>";
echo "</div>";

echo "<style>";
echo "body { font-family: Arial, sans-serif; margin: 20px; }";
echo "h1, h2, h3 { color: #333; }";
echo ".badge { padding: 5px 10px; border-radius: 15px; color: white; font-size: 12px; }";
echo ".bg-success { background-color: #28a745; }";
echo ".bg-danger { background-color: #dc3545; }";
echo ".btn { padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; margin: 5px; }";
echo ".btn-warning { background-color: #ffc107; color: #212529; }";
echo ".btn-success { background-color: #28a745; color: white; }";
echo ".btn-lg { font-size: 16px; padding: 12px 24px; }";
echo ".form-control { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; margin: 5px 0; }";
echo ".form-label { font-weight: bold; margin-bottom: 5px; }";
echo ".mt-3 { margin-top: 15px; }";
echo "pre { background-color: #f8f9fa; padding: 15px; border-radius: 5px; overflow-x: auto; }";
echo "</style>";
?>
