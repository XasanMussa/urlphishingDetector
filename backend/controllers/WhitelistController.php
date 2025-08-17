<?php
namespace App\Controllers;

use App\Models\DomainWhitelist;

class WhitelistController {
    private $whitelist;
    
    public function __construct() {
        $this->whitelist = new DomainWhitelist();
    }
    
    public function index() {
        // Handle POST actions
        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            $action = $_POST['action'] ?? '';
            
            switch ($action) {
                case 'add':
                    $this->add();
                    break;
                case 'delete':
                    $this->delete();
                    break;
                case 'move_from_blacklist':
                    $this->moveFromBlacklist();
                    break;
                default:
                    header('Location: /url_phishing_project/public/whitelist');
                    exit;
            }
        }
        
        $whitelistedDomains = $this->whitelist->getAllDomains();
        require_once __DIR__ . '/../views/whitelist.php';
    }
    
    public function add() {
        if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
            header('Location: /url_phishing_project/public/whitelist');
            exit;
        }
        
        // Check if user is admin - only admins can add domains to whitelist
        if (!isset($_SESSION['role']) || $_SESSION['role'] !== 'admin') {
            $_SESSION['error'] = "Access denied. Only administrators can add domains to whitelist.";
            header('Location: /url_phishing_project/public/whitelist');
            exit;
        }
        
        $domain = filter_var($_POST['domain'], FILTER_SANITIZE_STRING);
        $reason = filter_var($_POST['reason'], FILTER_SANITIZE_STRING);
        $userId = $_SESSION['user_id'] ?? null;
        
        if (empty($domain) || empty($reason)) {
            $_SESSION['error'] = "Domain and reason are required.";
            header('Location: /url_phishing_project/public/whitelist');
            exit;
        }
        
        try {
            $this->whitelist->addDomain($domain, $reason, $userId);
            $_SESSION['success'] = "Domain has been added to whitelist successfully.";
        } catch (\Exception $e) {
            $_SESSION['error'] = "Error adding domain: " . $e->getMessage();
        }
        
        header('Location: /url_phishing_project/public/whitelist');
        exit;
    }
    
    public function delete() {
        if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
            header('Location: /url_phishing_project/public/whitelist');
            exit;
        }
        
        // Check if user is admin - only admins can delete domains
        if (!isset($_SESSION['role']) || $_SESSION['role'] !== 'admin') {
            $_SESSION['error'] = "Access denied. Only administrators can delete domains from whitelist.";
            header('Location: /url_phishing_project/public/whitelist');
            exit;
        }
        
        $domainId = $_POST['domain_id'] ?? null;
        
        if (empty($domainId)) {
            $_SESSION['error'] = "Domain ID is required.";
            header('Location: /url_phishing_project/public/whitelist');
            exit;
        }
        
        try {
            // Get domain info first
            $domainInfo = $this->whitelist->getDomainById($domainId);
            if (!$domainInfo) {
                $_SESSION['error'] = "Domain not found in whitelist.";
                header('Location: /url_phishing_project/public/whitelist');
                exit;
            }
            
            if ($this->whitelist->deleteDomain($domainId)) {
                $_SESSION['success'] = "Domain '{$domainInfo['domain']}' has been removed from whitelist successfully.";
            } else {
                $_SESSION['error'] = "Failed to remove domain from whitelist.";
            }
        } catch (\Exception $e) {
            $_SESSION['error'] = "Error deleting domain: " . $e->getMessage();
        }
        
        header('Location: /url_phishing_project/public/whitelist');
        exit;
    }
    
    public function moveFromBlacklist() {
        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            $domain = $_POST['domain'] ?? '';
            $reason = $_POST['reason'] ?? 'Moved from blacklist to whitelist';
            $customReason = $_POST['custom_reason'] ?? '';
            
            // Use custom reason if provided
            if (!empty($customReason)) {
                $reason = $customReason;
            }
            
            if (empty($domain)) {
                if ($this->isAjaxRequest()) {
                    http_response_code(400);
                    echo json_encode(['success' => false, 'message' => 'Domain is required']);
                    return;
                } else {
                    $_SESSION['error'] = 'Domain is required';
                    $this->redirectBack();
                    return;
                }
            }
            
            // Only admins can move domains between blacklist and whitelist
            if (!isset($_SESSION['role']) || $_SESSION['role'] !== 'admin') {
                if ($this->isAjaxRequest()) {
                    echo json_encode(['success' => false, 'message' => 'Access denied. Only administrators can move domains between lists.']);
                    return;
                } else {
                    $_SESSION['error'] = 'Access denied. Only administrators can move domains between lists.';
                    $this->redirectBack();
                    return;
                }
            }
            
            $userId = $_SESSION['user_id'] ?? 'unknown';
            $userRole = $_SESSION['role'] ?? 'user';
            
            // Add user info to reason for tracking
            $finalReason = $reason . ' (Moved by admin: ' . $userRole . ' - User ID: ' . $userId . ')';
            
            try {
                // Check if domain is already whitelisted
                if ($this->whitelist->isWhitelisted($domain)) {
                    if ($this->isAjaxRequest()) {
                        echo json_encode(['success' => false, 'message' => 'Domain is already whitelisted']);
                        return;
                    } else {
                        $_SESSION['error'] = 'Domain is already whitelisted';
                        $this->redirectBack();
                        return;
                    }
                }
                
                // Move from blacklist to whitelist
                $this->whitelist->moveFromBlacklistToWhitelist($domain, $finalReason, $userId);
                
                if ($this->isAjaxRequest()) {
                    echo json_encode([
                        'success' => true, 
                        'message' => 'Domain "' . htmlspecialchars($domain) . '" moved from blacklist to whitelist successfully'
                    ]);
                    return;
                } else {
                    $_SESSION['success'] = 'Domain "' . htmlspecialchars($domain) . '" moved from blacklist to whitelist successfully';
                    $this->redirectBack();
                }
                
            } catch (\Exception $e) {
                error_log("Whitelist move error: " . $e->getMessage());
                if ($this->isAjaxRequest()) {
                    http_response_code(500);
                    echo json_encode(['success' => false, 'message' => 'Failed to move domain to whitelist: ' . $e->getMessage()]);
                    return;
                } else {
                    $_SESSION['error'] = 'Failed to move domain to whitelist: ' . $e->getMessage();
                    $this->redirectBack();
                }
            }
        }
    }
    
    private function redirectBack() {
        $referer = $_SERVER['HTTP_REFERER'] ?? '/public/whitelist';
        header('Location: ' . $referer);
        exit;
    }

    private function isAjaxRequest() {
        return !empty($_SERVER['HTTP_X_REQUESTED_WITH']) && 
               strtolower($_SERVER['HTTP_X_REQUESTED_WITH']) == 'xmlhttprequest';
    }
    
    public function action() {
        if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
            http_response_code(405);
            echo json_encode(['success' => false, 'message' => 'Method not allowed']);
            return;
        }
        
        // Check if user is admin - only admins can perform these actions
        if (!isset($_SESSION['role']) || $_SESSION['role'] !== 'admin') {
            http_response_code(403);
            echo json_encode(['success' => false, 'message' => 'Access denied. Only administrators can perform this action.']);
            return;
        }
        
        $action = $_POST['action'] ?? '';
        
        switch ($action) {
            case 'delete':
                $this->handleDeleteAction();
                break;
            case 'move_to_blacklist':
                $this->handleMoveToBlacklistAction();
                break;
            default:
                http_response_code(400);
                echo json_encode(['success' => false, 'message' => 'Invalid action']);
                return;
        }
    }
    
    private function handleDeleteAction() {
        $domain = $_POST['domain'] ?? '';
        
        if (empty($domain)) {
            http_response_code(400);
            echo json_encode(['success' => false, 'message' => 'Domain is required']);
            return;
        }
        
        try {
            // Find the domain ID first
            $domains = $this->whitelist->getAllDomains();
            $domainId = null;
            foreach ($domains as $d) {
                if ($d['domain'] === $domain) {
                    $domainId = $d['id'];
                    break;
                }
            }
            
            if (!$domainId) {
                echo json_encode(['success' => false, 'message' => 'Domain not found in whitelist']);
                return;
            }
            
            if ($this->whitelist->deleteDomain($domainId)) {
                echo json_encode(['success' => true, 'message' => 'Domain "' . htmlspecialchars($domain) . '" removed from whitelist successfully']);
            } else {
                echo json_encode(['success' => false, 'message' => 'Failed to remove domain from whitelist']);
            }
        } catch (\Exception $e) {
            error_log("Whitelist delete error: " . $e->getMessage());
            http_response_code(500);
            echo json_encode(['success' => false, 'message' => 'Error removing domain from whitelist: ' . $e->getMessage()]);
        }
    }
    
    private function handleMoveToBlacklistAction() {
        $domain = $_POST['domain'] ?? '';
        $reason = $_POST['reason'] ?? 'Moved from whitelist to blacklist by admin';
        
        if (empty($domain)) {
            http_response_code(400);
            echo json_encode(['success' => false, 'message' => 'Domain is required']);
            return;
        }
        
        try {
            // Find the domain ID first
            $domains = $this->whitelist->getAllDomains();
            $domainId = null;
            foreach ($domains as $d) {
                if ($d['domain'] === $domain) {
                    $domainId = $d['id'];
                    break;
                }
            }
            
            if (!$domainId) {
                echo json_encode(['success' => false, 'message' => 'Domain not found in whitelist']);
                return;
            }
            
            // Remove from whitelist
            if (!$this->whitelist->deleteDomain($domainId)) {
                echo json_encode(['success' => false, 'message' => 'Failed to remove domain from whitelist']);
                return;
            }
            
            // Add to blacklist
            $blacklistModel = new \App\Models\DomainBlacklist();
            $userId = $_SESSION['user_id'] ?? 1;
            
            if ($blacklistModel->addDomain($domain, $reason, $userId)) {
                echo json_encode(['success' => true, 'message' => 'Domain "' . htmlspecialchars($domain) . '" moved from whitelist to blacklist successfully']);
            } else {
                echo json_encode(['success' => false, 'message' => 'Failed to add domain to blacklist']);
            }
        } catch (\Exception $e) {
            error_log("Whitelist move to blacklist error: " . $e->getMessage());
            http_response_code(500);
            echo json_encode(['success' => false, 'message' => 'Error moving domain to blacklist: ' . $e->getMessage()]);
        }
    }
}
