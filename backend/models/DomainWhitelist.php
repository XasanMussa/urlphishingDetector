<?php
namespace App\Models;

use App\Config\Database;
use PDO;

class DomainWhitelist {
    private $db;
    
    public function __construct() {
        $this->db = Database::getDB();
    }
    
    public function getAllDomains() {
        $query = "SELECT 
                    id,
                    domain,
                    reason,
                    added_by,
                    added_date,
                    updated_date
                FROM domain_whitelist 
                ORDER BY added_date DESC";
                
        $stmt = $this->db->query($query);
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
    
    public function addDomain($domain, $reason, $userId) {
        try {
            // Check for duplicate first
            $stmt = $this->db->prepare("SELECT COUNT(*) FROM domain_whitelist WHERE domain = ?");
            $stmt->execute([$domain]);
            if ($stmt->fetchColumn() > 0) {
                throw new \Exception('Domain is already whitelisted.');
            }
            
            $this->db->beginTransaction();
            
            // Add to whitelist
            $stmt = $this->db->prepare(
                "INSERT INTO domain_whitelist (domain, reason, added_by) VALUES (?, ?, ?)"
            );
            $stmt->execute([$domain, $reason, $userId]);
            
            $this->db->commit();
            return true;
        } catch (\Exception $e) {
            $this->db->rollBack();
            throw $e;
        }
    }
    
    public function deleteDomain($domainId) {
        try {
            $stmt = $this->db->prepare("DELETE FROM domain_whitelist WHERE id = ?");
            return $stmt->execute([$domainId]);
        } catch (\Exception $e) {
            error_log("Error deleting domain from whitelist: " . $e->getMessage());
            return false;
        }
    }
    
    public function getDomainById($domainId) {
        try {
            $stmt = $this->db->prepare("SELECT * FROM domain_whitelist WHERE id = ?");
            $stmt->execute([$domainId]);
            return $stmt->fetch(PDO::FETCH_ASSOC);
        } catch (\Exception $e) {
            error_log("Error getting domain from whitelist: " . $e->getMessage());
            return false;
        }
    }
    
    public function isWhitelisted($domain) {
        try {
            $stmt = $this->db->prepare("SELECT COUNT(*) FROM domain_whitelist WHERE domain = ?");
            $stmt->execute([$domain]);
            return $stmt->fetchColumn() > 0;
        } catch (\Exception $e) {
            error_log("Error checking whitelist: " . $e->getMessage());
            return false;
        }
    }
    
    public function moveFromBlacklistToWhitelist($domain, $reason, $userId) {
        try {
            $this->db->beginTransaction();
            
            // Remove from blacklist
            $stmt = $this->db->prepare("DELETE FROM domain_blacklist WHERE domain = ?");
            $stmt->execute([$domain]);
            
            // Add to whitelist
            $stmt = $this->db->prepare(
                "INSERT INTO domain_whitelist (domain, reason, added_by) VALUES (?, ?, ?)"
            );
            $stmt->execute([$domain, $reason, $userId]);
            
            $this->db->commit();
            return true;
        } catch (\Exception $e) {
            $this->db->rollBack();
            throw $e;
        }
    }
    
    public function moveFromWhitelistToBlacklist($domain, $reason, $userId) {
        try {
            $this->db->beginTransaction();
            
            // Remove from whitelist
            $stmt = $this->db->prepare("DELETE FROM domain_whitelist WHERE domain = ?");
            $stmt->execute([$domain]);
            
            // Add to blacklist
            $stmt = $this->db->prepare(
                "INSERT INTO domain_blacklist (domain, reason, added_by) VALUES (?, ?, ?)"
            );
            $stmt->execute([$domain, $reason, $userId]);
            
            $this->db->commit();
            return true;
        } catch (\Exception $e) {
            $this->db->rollBack();
            throw $e;
        }
    }
    
    public function getTotalDomains() {
        try {
            $stmt = $this->db->query("SELECT COUNT(*) as total FROM domain_whitelist");
            $result = $stmt->fetch(PDO::FETCH_ASSOC);
            return $result['total'] ?? 0;
        } catch (\Exception $e) {
            error_log("Error getting total whitelisted domains: " . $e->getMessage());
            return 0;
        }
    }
}
