-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 01, 2025 at 10:23 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `url_phishing_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `api_keys`
--

CREATE TABLE `api_keys` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `api_key` varchar(64) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `daily_limit` int(11) DEFAULT 100,
  `requests_today` int(11) DEFAULT 0,
  `last_reset_date` date DEFAULT NULL,
  `last_used` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `domain_blacklist`
--

CREATE TABLE `domain_blacklist` (
  `id` int(11) NOT NULL,
  `domain` varchar(255) NOT NULL,
  `reason` text DEFAULT NULL,
  `added_by` int(11) DEFAULT NULL,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `domain_blacklist`
--

INSERT INTO `domain_blacklist` (`id`, `domain`, `reason`, `added_by`, `added_at`) VALUES
(37, 'rtcnv.nl', 'Auto-blacklisted: High confidence phishing detection (100%) - 2025-08-01 22:17:05', 16, '2025-08-01 20:17:05'),
(38, 'attalert.wixsite.com', 'Auto-blacklisted: High confidence phishing detection (100%) - 2025-08-01 22:20:27', 17, '2025-08-01 20:20:27');

-- --------------------------------------------------------

--
-- Table structure for table `domain_reports`
--

CREATE TABLE `domain_reports` (
  `id` int(11) NOT NULL,
  `domain` varchar(255) NOT NULL,
  `reported_by` int(11) NOT NULL,
  `reason` varchar(50) NOT NULL,
  `report_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `domain_reports`
--

INSERT INTO `domain_reports` (`id`, `domain`, `reported_by`, `reason`, `report_date`) VALUES
(205632, 'allegrolokalnie.oferta8211469.icu', 9, 'Added from scan result', '2025-07-25 12:07:28'),
(205633, 'allegro.oferta8211469.icu', 9, 'Added from scan result', '2025-07-25 13:44:35'),
(205634, 'www.myposaziendaleassistenza.com', 9, 'Added from scan result', '2025-07-25 15:11:03'),
(205635, 'allegro.oferta7321175.icu', 9, 'Added from scan result', '2025-07-26 02:02:52'),
(205636, 'tinnajane319.wixstudio.com', 9, 'Added from scan result', '2025-07-26 03:10:19'),
(205637, 'ttttttttrtcnv.nl', 9, 'Phishing: phishing', '2025-07-26 04:06:14'),
(205638, 'allegrolokalnie.pl-oferta8702097.sbs', 9, 'Phishing: phishing', '2025-07-27 04:41:51'),
(205639, 'allegrolokalnie.pl-oferta8702097.sbs', 9, 'Admin blacklisted', '2025-07-27 04:43:18'),
(205640, 'allegro.pl-kategorie78126373167215.shop', 9, 'Phishing: phishing', '2025-07-27 04:44:24'),
(205641, 'allegro.pl-kategorie78126373167215.shop', 9, 'Added from scan result', '2025-07-27 04:44:38'),
(205642, 'sinarmascoid.com', 9, 'Phishing: phishing', '2025-07-27 04:47:09'),
(205643, 'allegrolokalnie.pi-59282845.rest', 9, 'Phishing: phishing', '2025-07-27 04:47:47'),
(205644, 'allegro.pi-58217582.click', 9, 'Phishing: phishing', '2025-07-27 04:48:07'),
(205645, 'allegro.pl-92745835.cfd', 9, 'Phishing: phishing', '2025-07-27 04:48:28'),
(205646, 'dapptrustline.xyz/connect.html', 9, 'Admin blacklisted', '2025-07-31 02:51:35'),
(205647, 'dapptrustline.xyz', 9, 'Detected as phishing by AI scan', '2025-07-31 03:03:07'),
(205648, 'martrut-my.com', 9, 'Detected as phishing by AI scan', '2025-07-31 22:38:48'),
(205649, 'alibaba-inc.kefu.helps.live', 9, 'Detected as phishing by AI scan', '2025-07-31 22:59:23'),
(205650, 'banco-nacional.com/login', 9, 'Added from import scan', '2025-07-31 23:24:25'),
(205651, 'chamakhman.wixsite.com/my-site-4', 14, 'Added from import scan', '2025-08-01 16:59:13'),
(205652, 'just.edu.so', 14, 'Imported via bulk scan - Status: Safe - ✅ **SAFE**', '2025-08-01 19:25:51'),
(205653, 'rtnn.nl', 14, 'Imported via bulk scan - Status: Phishing - 🚨 **PH', '2025-08-01 19:25:51');

-- --------------------------------------------------------

--
-- Table structure for table `scanned_domains`
--

CREATE TABLE `scanned_domains` (
  `id` int(11) NOT NULL,
  `domain` varchar(255) NOT NULL,
  `first_scan_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_scan_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `total_scans` int(11) DEFAULT 1,
  `phishing_count` int(11) DEFAULT 0,
  `safe_count` int(11) DEFAULT 0,
  `average_confidence_score` decimal(5,2) DEFAULT 0.00,
  `last_scan_result` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`last_scan_result`)),
  `whois_info` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`whois_info`)),
  `domain_age` varchar(100) DEFAULT 'Unknown',
  `domain_registrar` varchar(255) DEFAULT 'Unknown',
  `domain_status` varchar(100) DEFAULT 'Unknown',
  `is_blacklisted` tinyint(1) DEFAULT 0,
  `blacklist_date` timestamp NULL DEFAULT NULL,
  `blacklist_reason` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `scanned_domains`
--

INSERT INTO `scanned_domains` (`id`, `domain`, `first_scan_date`, `last_scan_date`, `total_scans`, `phishing_count`, `safe_count`, `average_confidence_score`, `last_scan_result`, `whois_info`, `domain_age`, `domain_registrar`, `domain_status`, `is_blacklisted`, `blacklist_date`, `blacklist_reason`) VALUES
(36, 'www.youtube.com', '2025-08-01 17:49:43', '2025-08-01 17:49:43', 1, 0, 1, 95.00, '{\"url\":\"https:\\/\\/www.youtube.com\",\"domain\":\"www.youtube.com\",\"is_phishing\":false,\"confidence_score\":95,\"phishing_result\":\"safe\",\"features\":{\"URL Length\":23,\"Domain Length\":15,\"Path Length\":0,\"Query Length\":0,\"Dots in Domain\":2,\"Contains IP Address\":\"No\",\"Contains @ Symbol\":\"No\",\"Uses HTTPS\":\"Yes\",\"Has Multiple Subdomains\":\"No\",\"Contains Hexadecimal\":\"No\",\"Contains Numbers in Domain\":\"No\",\"Contains Special Chars\":\"No\",\"URL Depth\":0,\"Contains Random String\":\"No\",\"Suspicious TLD\":\"No\",\"Contains Brand Name\":\"No\",\"Brand Name Count\":0,\"Suspicious Words\":0,\"Domain Age\":\"7472 days\",\"Domain Registered\":\"Yes\",\"Domain Expiry\":\"2026-02-15 05:13:12\",\"Domain Status\":\"clientDeleteProhibited https:\\/\\/icann.org\\/epp#clientDeleteProhibited, clientTransferProhibited https:\\/\\/icann.org\\/epp#clientTransferProhibited, clientUpdateProhibited https:\\/\\/icann.org\\/epp#clientUpdateProhibited\",\"Domain Registrar\":\"MarkMonitor, Inc.\",\"Last Updated\":\"2025-01-14 10:06:34\",\"Domain Owner\":\"Google LLC\",\"WHOIS Server\":\"whois.markmonitor.com\",\"Nameservers\":\"NS1.GOOGLE.COM, NS2.GOOGLE.COM, NS3.GOOGLE.COM, NS4.GOOGLE.COM\",\"Domain ID\":\"142504053_DOMAIN_COM-VRSN\",\"Status Description\":\"Successfully processed\",\"Entropy Score\":3.19,\"url\":\"https:\\/\\/www.youtube.com\"},\"whois_info\":{\"Domain Name\":\"youtube.com\",\"Domain Age\":\"20 years 5 months\",\"Domain Status\":\"clientDeleteProhibited clientTransferProhibited clientUpdateProhibited serverDeleteProhibited serverTransferProhibited serverUpdateProhibited\",\"Domain Registrar\":\"MarkMonitor, Inc.\",\"Domain Expiry\":\"2026-02-15 05:13:12\",\"Last Updated\":\"2025-01-14 10:06:34\",\"Nameservers\":\"NS1.GOOGLE.COM\\nNS2.GOOGLE.COM\\nNS3.GOOGLE.COM\\nNS4.GOOGLE.COM\\n\",\"Registrant Organization\":\"Unknown\",\"Contact Email\":\"abusecomplaints@markmonitor.com\",\"Registrar IANA ID\":\"292\",\"Estimated Domain Age\":\"20 years 172 days\",\"Domain Name Extension\":\".com\",\"WHOIS Server\":\"whois.markmonitor.com\"},\"expert_analysis\":\"\\u2705 **SAFE**: This URL appears to be legitimate and safe to visit.\\n\\n**Additional Trust Factor**: Domain is in our trusted legitimate domains list.\\n\\n**Security Features Detected**:\\n\\n\\u2022 Secure HTTPS connection\\n\\n\\u2022 Uses proper domain name (not IP address)\\n\\n\\u2022 No suspicious special characters\\n\\n\\u2022 No random strings detected\\n\\n\\u2022 No suspicious keywords detected\\n\\n\\u2022 Normal domain structure\\n\\n\\u2022 Uses legitimate top-level domain\\n\\n\\u2022 Normal subdomain structure\\n\\n\\u2022 No brand name impersonation detected\\n\\n\\u2022 No suspicious @ symbols\\n\\n\\u2022 No suspicious numbers in domain\\n\\n\\ud83d\\udd12 **HTTPS**: Secure connection detected (good security practice)\\n\\n**Recommendations**:\\n\\n\\u2022 This URL belongs to a known legitimate website\\n\\n\\u2022 Safe to visit and use normally\\n\\n\\u2022 Always verify you\'re on the correct domain\",\"scan_timestamp\":\"2025-08-01 20:49:43\",\"status\":\"completed\",\"user_id\":14,\"is_admin_scan\":true}', '{\"Domain Name\":\"youtube.com\",\"Domain Age\":\"20 years 5 months\",\"Domain Status\":\"clientDeleteProhibited clientTransferProhibited clientUpdateProhibited serverDeleteProhibited serverTransferProhibited serverUpdateProhibited\",\"Domain Registrar\":\"MarkMonitor, Inc.\",\"Domain Expiry\":\"2026-02-15 05:13:12\",\"Last Updated\":\"2025-01-14 10:06:34\",\"Nameservers\":\"NS1.GOOGLE.COM\\nNS2.GOOGLE.COM\\nNS3.GOOGLE.COM\\nNS4.GOOGLE.COM\\n\",\"Registrant Organization\":\"Unknown\",\"Contact Email\":\"abusecomplaints@markmonitor.com\",\"Registrar IANA ID\":\"292\",\"Estimated Domain Age\":\"20 years 172 days\",\"Domain Name Extension\":\".com\",\"WHOIS Server\":\"whois.markmonitor.com\"}', '20 years 5 months', 'MarkMonitor, Inc.', 'clientDeleteProhibited clientTransferProhibited clientUpdateProhibited serverDeleteProhibited server', 0, NULL, NULL),
(37, 'rtcnv.nl', '2025-08-01 17:50:41', '2025-08-01 19:17:05', 3, 3, 0, 100.00, '{\"url\":\"https:\\/\\/rtcnv.nl\",\"domain\":\"rtcnv.nl\",\"is_phishing\":true,\"confidence_score\":100,\"phishing_result\":\"phishing\",\"features\":{\"URL Length\":16,\"Domain Length\":8,\"Path Length\":0,\"Query Length\":0,\"Dots in Domain\":1,\"Contains IP Address\":\"No\",\"Contains @ Symbol\":\"No\",\"Uses HTTPS\":\"Yes\",\"Has Multiple Subdomains\":\"No\",\"Contains Hexadecimal\":\"No\",\"Contains Numbers in Domain\":\"No\",\"Contains Special Chars\":\"No\",\"URL Depth\":0,\"Contains Random String\":\"No\",\"Suspicious TLD\":\"No\",\"Contains Brand Name\":\"No\",\"Brand Name Count\":0,\"Suspicious Words\":0,\"Domain Age\":\"9619 days\",\"Domain Registered\":\"Yes\",\"Domain Expiry\":\"\",\"Domain Status\":\"active\",\"Domain Registrar\":\"Unknown\",\"Last Updated\":\"2022-04-14 00:00:00\",\"Domain Owner\":\"Disabled due to GDPR\",\"WHOIS Server\":\"whois.domain-registry.nl\",\"Nameservers\":\"ns02.hostnet.nl, ns01.hostnet.nl\",\"Domain ID\":\"Unknown\",\"Status Description\":\"Successfully processed\",\"Entropy Score\":2.75,\"url\":\"https:\\/\\/rtcnv.nl\"},\"whois_info\":{\"Domain Name\":\"rtcnv.nl\",\"Domain Age\":\"26 years 4 months\",\"Domain Status\":\"active\",\"Domain Registrar\":\"Hostnet B.V.\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"2022-04-14 00:00:00\",\"Nameservers\":\"ns02.hostnet.nl\\nns01.hostnet.nl\\n\",\"Registrant Organization\":\"Unknown\",\"Contact Email\":\"abuse@hostnet.nl\",\"Registrar IANA ID\":\"1732\",\"Estimated Domain Age\":\"26 years 129 days\",\"Domain Name Extension\":\".nl\",\"WHOIS Server\":\"whois.domain-registry.nl\"},\"expert_analysis\":\"\\ud83d\\udea8 **PHISHING DETECTED**: This URL has been identified as a potential phishing threat.\\n\\n**AI Analysis**: Machine learning model detected suspicious patterns in this URL.\\n\\n**Reason**: Our AI model identified patterns commonly associated with phishing attacks.\\n\\n\\ud83d\\udd12 **HTTPS**: Secure connection detected (good security practice)\\n\\n**Recommendations**:\\n\\n\\u2022 Do not visit this URL under any circumstances\\n\\n\\u2022 Do not enter any personal information\\n\\n\\u2022 Report this URL to your IT security team\\n\\n\\u2022 Consider adding this domain to your blacklist\\n\\n\\u2022 If you already visited this URL, change your passwords immediately\",\"scan_timestamp\":\"2025-08-01 22:17:05\",\"status\":\"completed\",\"user_id\":16,\"is_admin_scan\":false}', '{\"Domain Name\":\"rtcnv.nl\",\"Domain Age\":\"26 years 4 months\",\"Domain Status\":\"active\",\"Domain Registrar\":\"Hostnet B.V.\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"2022-04-14 00:00:00\",\"Nameservers\":\"ns02.hostnet.nl\\nns01.hostnet.nl\\n\",\"Registrant Organization\":\"Unknown\",\"Contact Email\":\"abuse@hostnet.nl\",\"Registrar IANA ID\":\"1732\",\"Estimated Domain Age\":\"26 years 129 days\",\"Domain Name Extension\":\".nl\",\"WHOIS Server\":\"whois.domain-registry.nl\"}', '26 years 4 months', 'Hostnet B.V.', 'active', 0, NULL, NULL),
(38, 'just.edu.so', '2025-08-01 18:21:56', '2025-08-01 18:21:56', 1, 0, 1, 95.00, '{\"url\":\"https:\\/\\/just.edu.so\",\"domain\":\"just.edu.so\",\"is_phishing\":false,\"confidence_score\":95,\"phishing_result\":\"safe\",\"features\":{\"URL Length\":19,\"Domain Length\":11,\"Path Length\":0,\"Query Length\":0,\"Dots in Domain\":2,\"Contains IP Address\":\"No\",\"Contains @ Symbol\":\"No\",\"Uses HTTPS\":\"Yes\",\"Has Multiple Subdomains\":\"No\",\"Contains Hexadecimal\":\"No\",\"Contains Numbers in Domain\":\"No\",\"Contains Special Chars\":\"No\",\"URL Depth\":0,\"Contains Random String\":\"No\",\"Suspicious TLD\":\"No\",\"Contains Brand Name\":\"No\",\"Brand Name Count\":0,\"Suspicious Words\":0,\"Domain Age\":\"5388 days\",\"Domain Registered\":\"Yes\",\"Domain Expiry\":\"2026-12-31 00:00:00\",\"Domain Status\":\"inactive https:\\/\\/icann.org\\/epp#inactive, clientRenewProhibited https:\\/\\/icann.org\\/epp#clientRenewProhibited, serverRenewProhibited https:\\/\\/icann.org\\/epp#serverRenewProhibited\",\"Domain Registrar\":\"soNIC Reserved\",\"Last Updated\":\"2024-03-29 06:43:08\",\"Domain Owner\":\"Disabled due to GDPR\",\"WHOIS Server\":\"whois.nic.so\",\"Nameservers\":\"Not Available\",\"Domain ID\":\"18-sonic\",\"Status Description\":\"Successfully processed\",\"Entropy Score\":2.914,\"url\":\"https:\\/\\/just.edu.so\"},\"whois_info\":{\"Domain Name\":\"edu.so\",\"Domain Age\":\"14 years 9 months\",\"Domain Status\":\"inactive clientRenewProhibited serverRenewProhibited clientTransferProhibited serverTransferProhibited clientDeleteProhibited serverDeleteProhibited\",\"Domain Registrar\":\"12345 Uptown Funk\",\"Domain Expiry\":\"2026-12-31 00:00:00\",\"Last Updated\":\"2024-03-29 06:43:08\",\"Nameservers\":\"Unknown\",\"Registrant Organization\":\"SONIC\",\"Contact Email\":\"info@sonic.so\",\"Registrar IANA ID\":\"1515\",\"Estimated Domain Age\":\"14 years 278 days\",\"Domain Name Extension\":\".so\",\"WHOIS Server\":\"whois.nic.so\"},\"expert_analysis\":\"\\u2705 **SAFE**: This URL appears to be legitimate and safe to visit.\\n\\n**Additional Trust Factor**: Domain is in our trusted legitimate domains list.\\n\\n**Security Features Detected**:\\n\\n\\u2022 Secure HTTPS connection\\n\\n\\u2022 Uses proper domain name (not IP address)\\n\\n\\u2022 No suspicious special characters\\n\\n\\u2022 No random strings detected\\n\\n\\u2022 No suspicious keywords detected\\n\\n\\u2022 Normal domain structure\\n\\n\\u2022 Uses legitimate top-level domain\\n\\n\\u2022 Normal subdomain structure\\n\\n\\u2022 No brand name impersonation detected\\n\\n\\u2022 No suspicious @ symbols\\n\\n\\u2022 No suspicious numbers in domain\\n\\n\\ud83c\\udf93 **EDUCATIONAL INSTITUTION**: This is a verified Somali educational domain.\\n\\n\\ud83d\\udcda **Domain Type**: University\\/Educational Institution in Somalia\\n\\n\\ud83d\\udd12 **Security**: Educational domains are generally safe and legitimate.\\n\\n\\ud83d\\udd12 **HTTPS**: Secure connection detected (good security practice)\\n\\n**Recommendations**:\\n\\n\\u2022 This URL belongs to a known legitimate website\\n\\n\\u2022 Safe to visit and use normally\\n\\n\\u2022 Always verify you\'re on the correct domain\",\"scan_timestamp\":\"2025-08-01 21:21:56\",\"status\":\"completed\",\"user_id\":14,\"is_admin_scan\":true}', '{\"Domain Name\":\"edu.so\",\"Domain Age\":\"14 years 9 months\",\"Domain Status\":\"inactive clientRenewProhibited serverRenewProhibited clientTransferProhibited serverTransferProhibited clientDeleteProhibited serverDeleteProhibited\",\"Domain Registrar\":\"12345 Uptown Funk\",\"Domain Expiry\":\"2026-12-31 00:00:00\",\"Last Updated\":\"2024-03-29 06:43:08\",\"Nameservers\":\"Unknown\",\"Registrant Organization\":\"SONIC\",\"Contact Email\":\"info@sonic.so\",\"Registrar IANA ID\":\"1515\",\"Estimated Domain Age\":\"14 years 278 days\",\"Domain Name Extension\":\".so\",\"WHOIS Server\":\"whois.nic.so\"}', '14 years 9 months', '12345 Uptown Funk', 'inactive clientRenewProhibited serverRenewProhibited clientTransferProhibited serverTransferProhibit', 0, NULL, NULL),
(39, 'rtnn.nl', '2025-08-01 18:21:58', '2025-08-01 18:21:58', 1, 1, 0, 100.00, '{\"url\":\"https:\\/\\/rtnn.nl\",\"domain\":\"rtnn.nl\",\"is_phishing\":true,\"confidence_score\":100,\"phishing_result\":\"phishing\",\"features\":{\"URL Length\":15,\"Domain Length\":7,\"Path Length\":0,\"Query Length\":0,\"Dots in Domain\":1,\"Contains IP Address\":\"No\",\"Contains @ Symbol\":\"No\",\"Uses HTTPS\":\"Yes\",\"Has Multiple Subdomains\":\"No\",\"Contains Hexadecimal\":\"No\",\"Contains Numbers in Domain\":\"No\",\"Contains Special Chars\":\"No\",\"URL Depth\":0,\"Contains Random String\":\"No\",\"Suspicious TLD\":\"No\",\"Contains Brand Name\":\"No\",\"Brand Name Count\":0,\"Suspicious Words\":0,\"Domain Age\":\"328 days\",\"Domain Registered\":\"Yes\",\"Domain Expiry\":\"\",\"Domain Status\":\"active\",\"Domain Registrar\":\"Unknown\",\"Last Updated\":\"2024-09-07 00:00:00\",\"Domain Owner\":\"Disabled due to GDPR\",\"WHOIS Server\":\"whois.domain-registry.nl\",\"Nameservers\":\"dns1.namecheaphosting.com, dns2.namecheaphosting.com\",\"Domain ID\":\"Unknown\",\"Status Description\":\"Successfully processed\",\"Entropy Score\":2.128,\"url\":\"https:\\/\\/rtnn.nl\"},\"whois_info\":{\"Domain Name\":\"rtnn.nl\",\"Domain Age\":\"10 months 24 days\",\"Domain Status\":\"active\",\"Domain Registrar\":\"NAMECHEAP, INC.\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"2024-09-07 00:00:00\",\"Nameservers\":\"dns1.namecheaphosting.com\\ndns2.namecheaphosting.com\\n\",\"Registrant Organization\":\"Unknown\",\"Contact Email\":\"abuse@namecheap.com\",\"Registrar IANA ID\":\"1068\",\"Estimated Domain Age\":\"328 days\",\"Domain Name Extension\":\".nl\",\"WHOIS Server\":\"whois.domain-registry.nl\"},\"expert_analysis\":\"\\ud83d\\udea8 **PHISHING DETECTED**: This URL has been identified as a potential phishing threat.\\n\\n**AI Analysis**: Machine learning model detected suspicious patterns in this URL.\\n\\n**Reason**: Our AI model identified patterns commonly associated with phishing attacks.\\n\\n\\ud83d\\udd12 **HTTPS**: Secure connection detected (good security practice)\\n\\n**Recommendations**:\\n\\n\\u2022 Do not visit this URL under any circumstances\\n\\n\\u2022 Do not enter any personal information\\n\\n\\u2022 Report this URL to your IT security team\\n\\n\\u2022 Consider adding this domain to your blacklist\\n\\n\\u2022 If you already visited this URL, change your passwords immediately\",\"scan_timestamp\":\"2025-08-01 21:21:58\",\"status\":\"completed\",\"user_id\":14,\"is_admin_scan\":true}', '{\"Domain Name\":\"rtnn.nl\",\"Domain Age\":\"10 months 24 days\",\"Domain Status\":\"active\",\"Domain Registrar\":\"NAMECHEAP, INC.\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"2024-09-07 00:00:00\",\"Nameservers\":\"dns1.namecheaphosting.com\\ndns2.namecheaphosting.com\\n\",\"Registrant Organization\":\"Unknown\",\"Contact Email\":\"abuse@namecheap.com\",\"Registrar IANA ID\":\"1068\",\"Estimated Domain Age\":\"328 days\",\"Domain Name Extension\":\".nl\",\"WHOIS Server\":\"whois.domain-registry.nl\"}', '10 months 24 days', 'NAMECHEAP, INC.', 'active', 0, NULL, NULL),
(40, 'web.mfa.gov.so', '2025-08-01 18:27:57', '2025-08-01 18:34:08', 3, 1, 2, 96.67, '{\"url\":\"https:\\/\\/web.mfa.gov.so\",\"domain\":\"web.mfa.gov.so\",\"is_phishing\":false,\"confidence_score\":95,\"phishing_result\":\"safe\",\"features\":{\"URL Length\":22,\"Domain Length\":14,\"Path Length\":0,\"Query Length\":0,\"Dots in Domain\":3,\"Contains IP Address\":\"No\",\"Contains @ Symbol\":\"No\",\"Uses HTTPS\":\"Yes\",\"Has Multiple Subdomains\":\"Yes\",\"Contains Hexadecimal\":\"No\",\"Contains Numbers in Domain\":\"No\",\"Contains Special Chars\":\"No\",\"URL Depth\":0,\"Contains Random String\":\"No\",\"Suspicious TLD\":\"No\",\"Contains Brand Name\":\"No\",\"Brand Name Count\":0,\"Suspicious Words\":0,\"Domain Age\":\"5388 days\",\"Domain Registered\":\"Yes\",\"Domain Expiry\":\"2027-12-31 00:00:00\",\"Domain Status\":\"inactive https:\\/\\/icann.org\\/epp#inactive, clientRenewProhibited https:\\/\\/icann.org\\/epp#clientRenewProhibited, serverRenewProhibited https:\\/\\/icann.org\\/epp#serverRenewProhibited\",\"Domain Registrar\":\"soNIC Reserved\",\"Last Updated\":\"2024-02-08 13:12:27\",\"Domain Owner\":\"Disabled due to GDPR\",\"WHOIS Server\":\"whois.nic.so\",\"Nameservers\":\"Not Available\",\"Domain ID\":\"21-sonic\",\"Status Description\":\"Successfully processed\",\"Entropy Score\":3.325,\"url\":\"https:\\/\\/web.mfa.gov.so\"},\"whois_info\":{\"Domain Name\":\"gov.so\",\"Domain Age\":\"14 years 9 months\",\"Domain Status\":\"inactive clientRenewProhibited serverRenewProhibited clientTransferProhibited serverTransferProhibited clientDeleteProhibited serverDeleteProhibited\",\"Domain Registrar\":\"12345 Uptown Funk\",\"Domain Expiry\":\"2027-12-31 00:00:00\",\"Last Updated\":\"2024-02-08 13:12:27\",\"Nameservers\":\"Unknown\",\"Registrant Organization\":\"SONIC\",\"Contact Email\":\"info@sonic.so\",\"Registrar IANA ID\":\"1515\",\"Estimated Domain Age\":\"14 years 278 days\",\"Domain Name Extension\":\".so\",\"WHOIS Server\":\"whois.nic.so\"},\"expert_analysis\":\"\\u2705 **SAFE**: This URL appears to be legitimate and safe to visit.\\n\\n**Additional Trust Factor**: Domain is in our trusted legitimate domains list.\\n\\n**Security Features Detected**:\\n\\n\\u2022 Secure HTTPS connection\\n\\n\\u2022 Uses proper domain name (not IP address)\\n\\n\\u2022 No suspicious special characters\\n\\n\\u2022 No random strings detected\\n\\n\\u2022 No suspicious keywords detected\\n\\n\\u2022 Uses legitimate top-level domain\\n\\n\\u2022 No brand name impersonation detected\\n\\n\\u2022 No suspicious @ symbols\\n\\n\\u2022 No suspicious numbers in domain\\n\\n\\ud83d\\udd12 **HTTPS**: Secure connection detected (good security practice)\\n\\n**Recommendations**:\\n\\n\\u2022 This URL belongs to a known legitimate website\\n\\n\\u2022 Safe to visit and use normally\\n\\n\\u2022 Always verify you\'re on the correct domain\",\"scan_timestamp\":\"2025-08-01 21:34:08\",\"status\":\"completed\",\"user_id\":14,\"is_admin_scan\":true}', '{\"Domain Name\":\"gov.so\",\"Domain Age\":\"14 years 9 months\",\"Domain Status\":\"inactive clientRenewProhibited serverRenewProhibited clientTransferProhibited serverTransferProhibited clientDeleteProhibited serverDeleteProhibited\",\"Domain Registrar\":\"12345 Uptown Funk\",\"Domain Expiry\":\"2027-12-31 00:00:00\",\"Last Updated\":\"2024-02-08 13:12:27\",\"Nameservers\":\"Unknown\",\"Registrant Organization\":\"SONIC\",\"Contact Email\":\"info@sonic.so\",\"Registrar IANA ID\":\"1515\",\"Estimated Domain Age\":\"14 years 278 days\",\"Domain Name Extension\":\".so\",\"WHOIS Server\":\"whois.nic.so\"}', '14 years 9 months', '12345 Uptown Funk', 'inactive clientRenewProhibited serverRenewProhibited clientTransferProhibited serverTransferProhibit', 0, NULL, NULL),
(41, 'www.just.edu.so', '2025-08-01 19:10:08', '2025-08-01 19:10:08', 1, 0, 1, 95.00, '{\"url\":\"https:\\/\\/www.just.edu.so\",\"domain\":\"www.just.edu.so\",\"is_phishing\":false,\"confidence_score\":95,\"phishing_result\":\"safe\",\"features\":{\"URL Length\":23,\"Domain Length\":15,\"Path Length\":0,\"Query Length\":0,\"Dots in Domain\":3,\"Contains IP Address\":\"No\",\"Contains @ Symbol\":\"No\",\"Uses HTTPS\":\"Yes\",\"Has Multiple Subdomains\":\"Yes\",\"Contains Hexadecimal\":\"No\",\"Contains Numbers in Domain\":\"No\",\"Contains Special Chars\":\"No\",\"URL Depth\":0,\"Contains Random String\":\"No\",\"Suspicious TLD\":\"No\",\"Contains Brand Name\":\"No\",\"Brand Name Count\":0,\"Suspicious Words\":0,\"Domain Age\":\"5388 days\",\"Domain Registered\":\"Yes\",\"Domain Expiry\":\"2026-12-31 00:00:00\",\"Domain Status\":\"inactive https:\\/\\/icann.org\\/epp#inactive, clientRenewProhibited https:\\/\\/icann.org\\/epp#clientRenewProhibited, serverRenewProhibited https:\\/\\/icann.org\\/epp#serverRenewProhibited\",\"Domain Registrar\":\"soNIC Reserved\",\"Last Updated\":\"2024-03-29 06:43:08\",\"Domain Owner\":\"Disabled due to GDPR\",\"WHOIS Server\":\"whois.nic.so\",\"Nameservers\":\"Not Available\",\"Domain ID\":\"18-sonic\",\"Status Description\":\"Successfully processed\",\"Entropy Score\":3.006,\"url\":\"https:\\/\\/www.just.edu.so\"},\"whois_info\":{\"Domain Name\":\"edu.so\",\"Domain Age\":\"14 years 9 months\",\"Domain Status\":\"inactive clientRenewProhibited serverRenewProhibited clientTransferProhibited serverTransferProhibited clientDeleteProhibited serverDeleteProhibited\",\"Domain Registrar\":\"12345 Uptown Funk\",\"Domain Expiry\":\"2026-12-31 00:00:00\",\"Last Updated\":\"2024-03-29 06:43:08\",\"Nameservers\":\"Unknown\",\"Registrant Organization\":\"SONIC\",\"Contact Email\":\"info@sonic.so\",\"Registrar IANA ID\":\"1515\",\"Estimated Domain Age\":\"14 years 278 days\",\"Domain Name Extension\":\".so\",\"WHOIS Server\":\"whois.nic.so\"},\"expert_analysis\":\"\\u2705 **SAFE**: This URL appears to be legitimate and safe to visit.\\n\\n**Additional Trust Factor**: Domain is in our trusted legitimate domains list.\\n\\n**Security Features Detected**:\\n\\n\\u2022 Secure HTTPS connection\\n\\n\\u2022 Uses proper domain name (not IP address)\\n\\n\\u2022 No suspicious special characters\\n\\n\\u2022 No random strings detected\\n\\n\\u2022 No suspicious keywords detected\\n\\n\\u2022 Uses legitimate top-level domain\\n\\n\\u2022 No brand name impersonation detected\\n\\n\\u2022 No suspicious @ symbols\\n\\n\\u2022 No suspicious numbers in domain\\n\\n\\ud83c\\udf93 **EDUCATIONAL INSTITUTION**: This is a verified Somali educational domain.\\n\\n\\ud83d\\udcda **Domain Type**: University\\/Educational Institution in Somalia\\n\\n\\ud83d\\udd12 **Security**: Educational domains are generally safe and legitimate.\\n\\n\\ud83d\\udd12 **HTTPS**: Secure connection detected (good security practice)\\n\\n**Recommendations**:\\n\\n\\u2022 This URL belongs to a known legitimate website\\n\\n\\u2022 Safe to visit and use normally\\n\\n\\u2022 Always verify you\'re on the correct domain\",\"scan_timestamp\":\"2025-08-01 22:10:08\",\"status\":\"completed\",\"user_id\":16,\"is_admin_scan\":false}', '{\"Domain Name\":\"edu.so\",\"Domain Age\":\"14 years 9 months\",\"Domain Status\":\"inactive clientRenewProhibited serverRenewProhibited clientTransferProhibited serverTransferProhibited clientDeleteProhibited serverDeleteProhibited\",\"Domain Registrar\":\"12345 Uptown Funk\",\"Domain Expiry\":\"2026-12-31 00:00:00\",\"Last Updated\":\"2024-03-29 06:43:08\",\"Nameservers\":\"Unknown\",\"Registrant Organization\":\"SONIC\",\"Contact Email\":\"info@sonic.so\",\"Registrar IANA ID\":\"1515\",\"Estimated Domain Age\":\"14 years 278 days\",\"Domain Name Extension\":\".so\",\"WHOIS Server\":\"whois.nic.so\"}', '14 years 9 months', '12345 Uptown Funk', 'inactive clientRenewProhibited serverRenewProhibited clientTransferProhibited serverTransferProhibit', 0, NULL, NULL),
(42, 'attalert.wixsite.com', '2025-08-01 19:20:27', '2025-08-01 19:20:27', 1, 1, 0, 100.00, '{\"url\":\"https:\\/\\/attalert.wixsite.com\\/currentlyatt\",\"domain\":\"attalert.wixsite.com\",\"is_phishing\":true,\"confidence_score\":100,\"phishing_result\":\"phishing\",\"features\":{\"URL Length\":41,\"Domain Length\":20,\"Path Length\":13,\"Query Length\":0,\"Dots in Domain\":2,\"Contains IP Address\":\"No\",\"Contains @ Symbol\":\"No\",\"Uses HTTPS\":\"Yes\",\"Has Multiple Subdomains\":\"No\",\"Contains Hexadecimal\":\"No\",\"Contains Numbers in Domain\":\"No\",\"Contains Special Chars\":\"No\",\"URL Depth\":1,\"Contains Random String\":\"No\",\"Suspicious TLD\":\"No\",\"Contains Brand Name\":\"No\",\"Brand Name Count\":0,\"Suspicious Words\":1,\"Domain Age\":\"4832 days\",\"Domain Registered\":\"Yes\",\"Domain Expiry\":\"2026-05-08 23:35:02\",\"Domain Status\":\"clientDeleteProhibited https:\\/\\/icann.org\\/epp#clientDeleteProhibited, clientRenewProhibited https:\\/\\/icann.org\\/epp#clientRenewProhibited, clientTransferProhibited https:\\/\\/icann.org\\/epp#clientTransferProhibited\",\"Domain Registrar\":\"Unknown\",\"Last Updated\":\"2024-05-01 08:41:15\",\"Domain Owner\":\"Private Registration\",\"WHOIS Server\":\"whois.godaddy.com\",\"Nameservers\":\"DNS1.P07.NSONE.NET, DNS2.P07.NSONE.NET, DNS3.P07.NSONE.NET, DNS4.P07.NSONE.NET\",\"Domain ID\":\"1719029895_DOMAIN_COM-VRSN\",\"Status Description\":\"Successfully processed\",\"Entropy Score\":3.522,\"url\":\"https:\\/\\/attalert.wixsite.com\\/currentlyatt\"},\"whois_info\":{\"Domain Name\":\"attalert.wixsite.com\",\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"Unknown\",\"Registrant Organization\":\"Unknown\",\"Contact Email\":\"Unknown\",\"Registrar IANA ID\":\"Unknown\",\"Estimated Domain Age\":\"Unknown\",\"Domain Name Extension\":\".wixsite.com\",\"WHOIS Server\":\"whois.verisign-grs.net\"},\"expert_analysis\":\"\\ud83d\\udea8 **PHISHING DETECTED**: This URL has been identified as a potential phishing threat.\\n\\n**Detected Suspicious Features**:\\n\\n\\u2022 Suspicious Keywords, High Entropy\\n\\n\\n\\n**Why this is flagged as phishing**:\\n\\n\\u2022 Contains suspicious keywords (1 detected)\\n\\n\\u2022 High entropy score (suspicious randomness)\\n\\n\\ud83d\\udd12 **HTTPS**: Secure connection detected (good security practice)\\n\\n**Recommendations**:\\n\\n\\u2022 Do not visit this URL under any circumstances\\n\\n\\u2022 Do not enter any personal information\\n\\n\\u2022 Report this URL to your IT security team\\n\\n\\u2022 Consider adding this domain to your blacklist\\n\\n\\u2022 If you already visited this URL, change your passwords immediately\",\"scan_timestamp\":\"2025-08-01 22:20:27\",\"status\":\"completed\",\"user_id\":17,\"is_admin_scan\":false}', '{\"Domain Name\":\"attalert.wixsite.com\",\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"Unknown\",\"Registrant Organization\":\"Unknown\",\"Contact Email\":\"Unknown\",\"Registrar IANA ID\":\"Unknown\",\"Estimated Domain Age\":\"Unknown\",\"Domain Name Extension\":\".wixsite.com\",\"WHOIS Server\":\"whois.verisign-grs.net\"}', 'Unknown', 'Unknown', 'Active', 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `url_scans`
--

CREATE TABLE `url_scans` (
  `id` int(11) NOT NULL,
  `url` varchar(2048) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `is_phishing` tinyint(1) NOT NULL,
  `confidence_score` decimal(5,2) DEFAULT NULL,
  `scan_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `risk_level` varchar(20) DEFAULT 'UNKNOWN',
  `features` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`features`)),
  `expert_analysis` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`expert_analysis`)),
  `whois_info` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`whois_info`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `url_scans`
--

INSERT INTO `url_scans` (`id`, `url`, `user_id`, `is_phishing`, `confidence_score`, `scan_date`, `risk_level`, `features`, `expert_analysis`, `whois_info`) VALUES
(84, 'https://rtcnv.nl/', 9, 0, NULL, '2025-07-26 04:02:14', 'LOW', '[]', '{\"explanations\":[\"safe\"]}', '{\"info\":\"Unfortunately, I am unable to provide WHOIS and domain information for specific URLs. You can obtain this information by visiting a WHOIS lookup service or contacting the domain registrar directly.\"}'),
(85, 'https://rtcnv.nl/', 9, 0, NULL, '2025-07-26 04:02:49', 'LOW', '[]', '{\"explanations\":[\"safe\"]}', '{\"info\":\"The domain https:\\/\\/rtcnv.nl\\/ is registered in the Netherlands. The WHOIS information indicates that the domain was registered on February 4, 2004. The domain appears to be associated with a company or organization. Additional detailed WHOIS information may require a paid service.\"}'),
(86, 'https://ttttttttrtcnv.nl/', 9, 1, NULL, '2025-07-26 04:06:14', 'HIGH', '[]', '{\"explanations\":[\"phishing\"]}', '{\"info\":null}'),
(87, 'https://www.youtube.com/', 9, 0, NULL, '2025-07-27 03:35:05', 'LOW', '[]', '{\"explanations\":[\"safe\"]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"Unknown\"}'),
(88, 'https://rtcnv.nl/', 9, 0, NULL, '2025-07-27 03:35:55', 'LOW', '[]', '{\"explanations\":[\"safe\"]}', '{\"Domain Age\":\"39 years 3 months\",\"Domain Status\":\"ACTIVE\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"Unknown\"}'),
(89, 'https://corporatefinanceinstitute.com', 9, 0, NULL, '2025-07-27 03:38:41', 'LOW', '[]', '{\"explanations\":[\"safe\"]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active\",\"Domain Registrar\":\"<\\/div><div class=\\\"df-value\\\">NameCheap, Inc.<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">IANA ID:<\\/div><div class=\\\"df-value\\\">1068<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Abuse Email:<\\/div><div class=\\\"df-value\\\">abuse@namecheap.com<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Abuse Phone:<\\/div><div class=\\\"df-value\\\">+1.6613102107<\\/div><\\/div><\\/div><div class=\\\"df-block\\\"><div class=\\\"df-heading\\\"><span class=\\\"df-ico-regcon\\\"><\\/span>Registrant Contact<\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Organization:<\\/div><div class=\\\"df-value\\\">Privacy service provided by Withheld for Privacy ehf<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Street:<\\/div><div class=\\\"df-value\\\">Kalkofnsvegur 2<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">City:<\\/div><div class=\\\"df-value\\\">Reykjavik<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">State:<\\/div><div class=\\\"df-value\\\">Capital Region<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Postal Code:<\\/div><div class=\\\"df-value\\\">101<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Country:<\\/div><div class=\\\"df-value\\\">IS<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Phone:<\\/div><div class=\\\"df-value\\\">+354.4212434<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Email:<\\/div><div class=\\\"df-value\\\"><img src=\\\"\\/eimg\\/5\\/a0\\/5a0e844a1fdf26b93c9a7cb45905c7e99f4d12b0.png\\\" class=\\\"email\\\" alt=\\\"email\\\" loading=\\\"lazy\\\">@withheldforprivacy.com<\\/div><\\/div><\\/div><div class=\\\"df-block\\\"><div class=\\\"df-heading\\\"><span class=\\\"df-ico-admcon\\\"><\\/span>Administrative Contact<\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Organization:<\\/div><div class=\\\"df-value\\\">Privacy service provided by Withheld for Privacy ehf<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Street:<\\/div><div class=\\\"df-value\\\">Kalkofnsvegur 2<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">City:<\\/div><div class=\\\"df-value\\\">Reykjavik<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">State:<\\/div><div class=\\\"df-value\\\">Capital Region<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Postal Code:<\\/div><div class=\\\"df-value\\\">101<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Country:<\\/div><div class=\\\"df-value\\\">IS<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Phone:<\\/div><div class=\\\"df-value\\\">+354.4212434<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Email:<\\/div><div class=\\\"df-value\\\"><img src=\\\"\\/eimg\\/5\\/a0\\/5a0e844a1fdf26b93c9a7cb45905c7e99f4d12b0.png\\\" class=\\\"email\\\" alt=\\\"email\\\" loading=\\\"lazy\\\">@withheldforprivacy.com<\\/div><\\/div><\\/div><div class=\\\"df-block\\\"><div class=\\\"df-heading\\\"><span class=\\\"df-ico-tekcon\\\"><\\/span>Technical Contact<\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Organization:<\\/div><div class=\\\"df-value\\\">Privacy service provided by Withheld for Privacy ehf<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Street:<\\/div><div class=\\\"df-value\\\">Kalkofnsvegur 2<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">City:<\\/div><div class=\\\"df-value\\\">Reykjavik<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">State:<\\/div><div class=\\\"df-value\\\">Capital Region<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Postal Code:<\\/div><div class=\\\"df-value\\\">101<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Country:<\\/div><div class=\\\"df-value\\\">IS<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Phone:<\\/div><div class=\\\"df-value\\\">+354.4212434<\\/div><\\/div><div class=\\\"df-row\\\"><div class=\\\"df-label\\\">Email:<\\/div><div class=\\\"df-value\\\"><img src=\\\"\\/eimg\\/5\\/a0\\/5a0e844a1fdf26b93c9a7cb45905c7e99f4d12b0.png\\\" class=\\\"email\\\" alt=\\\"email\\\" loading=\\\"lazy\\\">@withheldforprivacy.com<\\/div><\\/div><\\/div><\\/div>\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"Unknown\"}'),
(90, 'https://corporatefinanceinstitute.com/', 9, 0, NULL, '2025-07-27 03:42:25', 'LOW', '[]', '{\"explanations\":[\"safe\"]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active\",\"Domain Registrar\":\"Cloudflare, Inc.\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"CLOUDFLARENET\"}'),
(91, 'https://www.youtube.com', 9, 0, NULL, '2025-07-27 03:45:55', 'LOW', '[]', '{\"explanations\":[\"safe\"]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active (has CNAME)\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"Unknown\"}'),
(92, 'https://corporatefinanceinstitute.com', 9, 0, NULL, '2025-07-27 04:19:17', 'LOW', '[]', '{\"explanations\":[\"safe\"]}', '{\"Domain Age\":\"9 years 8 months\",\"Domain Status\":\"clientTransferProhibited https:\\/\\/icann.org\\/epp#clientTransferProhibited\",\"Domain Registrar\":\"NameCheap, Inc.\",\"Domain Expiry\":\"2032-10-29 04:03:07\",\"Last Updated\":\"2023-07-11 21:16:25\",\"Nameservers\":\"CHUCK.NS.CLOUDFLARE.COM, DEB.NS.CLOUDFLARE.COM\"}'),
(93, 'http://allegrolokalnie.pl-oferta8702097.sbs', 9, 1, NULL, '2025-07-27 04:41:51', 'HIGH', '[]', '{\"explanations\":[\"phishing\"]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"Unknown\"}'),
(94, 'https://allegrolokalnie.pl-oferta8702097.sbs', 9, 1, NULL, '2025-07-27 04:42:51', 'HIGH', '[]', '{\"explanations\":[\"phishing\"]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"Unknown\"}'),
(95, 'http://allegro.pl-kategorie78126373167215.shop', 9, 1, NULL, '2025-07-27 04:44:24', 'HIGH', '[]', '{\"explanations\":[\"phishing\"]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"Unknown\"}'),
(96, 'https://allegro.pl-kategorie78126373167215.shop', 9, 1, NULL, '2025-07-27 04:46:36', 'HIGH', '[]', '{\"explanations\":[\"phishing\"]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"Unknown\"}'),
(97, 'https://sinarmascoid.com', 9, 1, NULL, '2025-07-27 04:47:09', 'HIGH', '[]', '{\"explanations\":[\"phishing\"]}', '{\"Domain Age\":\"8 months 1 day\",\"Domain Status\":\"ok https:\\/\\/icann.org\\/epp#ok\",\"Domain Registrar\":\"Squarespace Domains II LLC\",\"Domain Expiry\":\"2025-11-26 04:39:32\",\"Last Updated\":\"2025-05-27 14:58:51\",\"Nameservers\":\"GUSS.NS.CLOUDFLARE.COM, MINA.NS.CLOUDFLARE.COM\"}'),
(98, 'https://allegrolokalnie.pi-59282845.rest', 9, 1, NULL, '2025-07-27 04:47:47', 'HIGH', '[]', '{\"explanations\":[\"phishing\"]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"Unknown\"}'),
(99, 'https://allegro.pi-58217582.click', 9, 1, NULL, '2025-07-27 04:48:07', 'HIGH', '[]', '{\"explanations\":[\"phishing\"]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"Unknown\"}'),
(100, 'https://allegro.pl-92745835.cfd', 9, 1, NULL, '2025-07-27 04:48:28', 'HIGH', '[]', '{\"explanations\":[\"phishing\"]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"Unknown\"}'),
(101, 'https://jazeerauniversity.edu.so', 9, 0, 100.00, '2025-07-27 04:49:04', 'LOW', '[]', '{\"explanations\":[\"Somalia university domain (.edu.so) is always safe.\"]}', '{\"Domain Age\":\"12 years 5 months\",\"Domain Status\":\"clientDeleteProhibited https:\\/\\/icann.org\\/epp#clientDeleteProhibited, serverDeleteProhibited https:\\/\\/icann.org\\/epp#serverDeleteProhibited\",\"Domain Registrar\":\"SoNIC DotEDU Registry\",\"Domain Expiry\":\"2026-12-31 00:00:00\",\"Last Updated\":\"2025-02-20 12:39:52\",\"Nameservers\":\"ns8305.hostgator.com, ns8306.hostgator.com\"}'),
(102, 'https://just.edu.so', 9, 0, 100.00, '2025-07-27 04:50:09', 'LOW', '[]', '{\"explanations\":[\"Somalia university domain (.edu.so) is always safe.\"]}', '{\"Domain Age\":\"13 years 2 months\",\"Domain Status\":\"clientDeleteProhibited https:\\/\\/icann.org\\/epp#clientDeleteProhibited, serverDeleteProhibited https:\\/\\/icann.org\\/epp#serverDeleteProhibited\",\"Domain Registrar\":\"SoNIC DotEDU Registry\",\"Domain Expiry\":\"2026-12-31 00:00:00\",\"Last Updated\":\"2025-02-20 12:39:52\",\"Nameservers\":\"ns1.stackdns.com, ns2.stackdns.com, ns3.stackdns.com, ns4.stackdns.com\"}'),
(103, 'https://jazeerauniversity.edu.so', 9, 0, 100.00, '2025-07-27 04:50:26', 'LOW', '[]', '{\"explanations\":[\"Somalia university domain (.edu.so) is always safe.\"]}', '{\"Domain Age\":\"12 years 5 months\",\"Domain Status\":\"clientDeleteProhibited https:\\/\\/icann.org\\/epp#clientDeleteProhibited, serverDeleteProhibited https:\\/\\/icann.org\\/epp#serverDeleteProhibited\",\"Domain Registrar\":\"SoNIC DotEDU Registry\",\"Domain Expiry\":\"2026-12-31 00:00:00\",\"Last Updated\":\"2025-02-20 12:39:52\",\"Nameservers\":\"ns8305.hostgator.com, ns8306.hostgator.com\"}'),
(104, 'http://allegro.pl-92745835.cfd', NULL, 1, NULL, '2025-07-27 04:52:39', 'HIGH', '[]', '{\"explanations\":[\"phishing\"]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"Unknown\"}'),
(105, 'http://sinarmascoid.com', NULL, 1, NULL, '2025-07-27 04:53:21', 'HIGH', '[]', '{\"explanations\":[\"phishing\"]}', '{\"Domain Age\":\"8 months 1 day\",\"Domain Status\":\"ok https:\\/\\/icann.org\\/epp#ok\",\"Domain Registrar\":\"Squarespace Domains II LLC\",\"Domain Expiry\":\"2025-11-26 04:39:32\",\"Last Updated\":\"2025-05-27 14:58:51\",\"Nameservers\":\"GUSS.NS.CLOUDFLARE.COM, MINA.NS.CLOUDFLARE.COM\"}'),
(106, 'http://sinarmascoid.com', NULL, 1, NULL, '2025-07-27 05:01:21', 'HIGH', '[]', '{\"explanations\":[\"phishing\"]}', '{\"Domain Age\":\"8 months 1 day\",\"Domain Status\":\"ok https:\\/\\/icann.org\\/epp#ok\",\"Domain Registrar\":\"Squarespace Domains II LLC\",\"Domain Expiry\":\"2025-11-26 04:39:32\",\"Last Updated\":\"2025-05-27 14:58:51\",\"Nameservers\":\"GUSS.NS.CLOUDFLARE.COM, MINA.NS.CLOUDFLARE.COM\"}'),
(107, 'https://www.youtube.com/', 9, 0, 15.00, '2025-07-29 03:34:05', 'LOW', '{\"URL Length\":24,\"Domain Length\":15,\"Path Length\":1,\"Query Length\":0,\"Dots in Domain\":2,\"Contains IP Address\":\"No\",\"Contains @ Symbol\":\"No\",\"Uses HTTPS\":\"Yes\",\"Has Multiple Subdomains\":\"No\",\"Contains Hexadecimal\":\"No\",\"Contains Numbers in Domain\":\"No\",\"Contains Special Chars\":\"No\",\"Contains Random String\":\"No\",\"Suspicious TLD\":\"No\",\"Contains Brand Name\":\"No\",\"Brand Name Count\":0,\"Suspicious Words\":0,\"Domain Age\":\"7468 days\",\"Domain Registered\":\"Yes\",\"Domain Expiry\":\"2026-02-15 05:13:12\",\"Domain Status\":\"clientDeleteProhibited https:\\/\\/icann.org\\/epp#clientDeleteProhibited, clientTransferProhibited https:\\/\\/icann.org\\/epp#clientTransferProhibited, clientUpdateProhibited https:\\/\\/icann.org\\/epp#clientUpdateProhibited\",\"Domain Registrar\":\"MarkMonitor, Inc.\",\"Last Updated\":\"2025-01-14 10:06:34\",\"Domain Owner\":\"Google LLC\",\"WHOIS Server\":\"whois.markmonitor.com\",\"Nameservers\":\"NS1.GOOGLE.COM, NS2.GOOGLE.COM, NS3.GOOGLE.COM, NS4.GOOGLE.COM\",\"Domain ID\":\"142504053_DOMAIN_COM-VRSN\",\"Status Description\":\"Successfully processed\",\"Entropy Score\":3.19}', '{\"explanations\":[\"R1 AI Model: safe\"],\"safe_occurrences\":1,\"phishing_occurrences\":0,\"blacklist_status\":\"Not Blacklisted\",\"server_ip\":\"172.24.48.1\",\"asn\":\"Unknown\",\"geo\":{\"country\":\"Unknown\"},\"history\":[]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active (has CNAME)\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"Unknown\"}'),
(108, 'https://www.youtube.com/', 9, 0, 15.00, '2025-07-29 03:43:54', 'LOW', '{\"URL Length\":24,\"Domain Length\":15,\"Path Length\":1,\"Query Length\":0,\"Dots in Domain\":2,\"Contains IP Address\":\"No\",\"Contains @ Symbol\":\"No\",\"Uses HTTPS\":\"Yes\",\"Has Multiple Subdomains\":\"No\",\"Contains Hexadecimal\":\"No\",\"Contains Numbers in Domain\":\"No\",\"Contains Special Chars\":\"No\",\"Contains Random String\":\"No\",\"Suspicious TLD\":\"No\",\"Contains Brand Name\":\"No\",\"Brand Name Count\":0,\"Suspicious Words\":0,\"Domain Age\":\"7468 days\",\"Domain Registered\":\"Yes\",\"Domain Expiry\":\"2026-02-15 05:13:12\",\"Domain Status\":\"clientDeleteProhibited https:\\/\\/icann.org\\/epp#clientDeleteProhibited, clientTransferProhibited https:\\/\\/icann.org\\/epp#clientTransferProhibited, clientUpdateProhibited https:\\/\\/icann.org\\/epp#clientUpdateProhibited\",\"Domain Registrar\":\"MarkMonitor, Inc.\",\"Last Updated\":\"2025-01-14 10:06:34\",\"Domain Owner\":\"Google LLC\",\"WHOIS Server\":\"whois.markmonitor.com\",\"Nameservers\":\"NS1.GOOGLE.COM, NS2.GOOGLE.COM, NS3.GOOGLE.COM, NS4.GOOGLE.COM\",\"Domain ID\":\"142504053_DOMAIN_COM-VRSN\",\"Status Description\":\"Successfully processed\",\"Entropy Score\":3.19}', '{\"explanations\":[\"R1 AI Model: safe\"],\"safe_occurrences\":1,\"phishing_occurrences\":0,\"blacklist_status\":\"Not Blacklisted\",\"server_ip\":\"172.24.48.1\",\"asn\":\"Unknown\",\"geo\":{\"country\":\"Unknown\"},\"history\":[]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active (SSL secured)\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"2025-07-07 10:34:03\",\"Nameservers\":\"Unknown\"}'),
(109, 'https://www.just.edu.so/', 9, 0, 15.00, '2025-07-29 04:15:26', 'LOW', '{\"URL Length\":24,\"Domain Length\":15,\"Path Length\":1,\"Query Length\":0,\"Dots in Domain\":3,\"Contains IP Address\":\"No\",\"Contains @ Symbol\":\"No\",\"Uses HTTPS\":\"Yes\",\"Has Multiple Subdomains\":\"Yes\",\"Contains Hexadecimal\":\"No\",\"Contains Numbers in Domain\":\"No\",\"Contains Special Chars\":\"No\",\"Contains Random String\":\"No\",\"Suspicious TLD\":\"No\",\"Contains Brand Name\":\"No\",\"Brand Name Count\":0,\"Suspicious Words\":0,\"Domain Age\":\"5385 days\",\"Domain Registered\":\"Yes\",\"Domain Expiry\":\"2026-12-31 00:00:00\",\"Domain Status\":\"inactive https:\\/\\/icann.org\\/epp#inactive, clientRenewProhibited https:\\/\\/icann.org\\/epp#clientRenewProhibited, serverRenewProhibited https:\\/\\/icann.org\\/epp#serverRenewProhibited\",\"Domain Registrar\":\"soNIC Reserved\",\"Last Updated\":\"2024-03-29 06:43:08\",\"Domain Owner\":\"Disabled due to GDPR\",\"WHOIS Server\":\"whois.nic.so\",\"Nameservers\":\"Not Available\",\"Domain ID\":\"18-sonic\",\"Status Description\":\"Successfully processed\",\"Entropy Score\":3.006}', '{\"explanations\":[\"R1 AI Model: Somalia university domain (.edu.so) is always safe.\"],\"safe_occurrences\":1,\"phishing_occurrences\":0,\"blacklist_status\":\"Not Blacklisted\",\"server_ip\":\"172.24.48.1\",\"asn\":\"Unknown\",\"geo\":{\"country\":\"Unknown\"},\"history\":[]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active (SSL secured)\",\"Domain Registrar\":\"Unknown\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"2025-07-26 14:20:10\",\"Nameservers\":\"Unknown\"}'),
(110, 'https://www.youtube.com/', 9, 0, 15.00, '2025-07-29 05:21:08', 'LOW', '{\"URL Length\":24,\"Domain Length\":15,\"Path Length\":1,\"Query Length\":0,\"Dots in Domain\":2,\"Contains IP Address\":\"No\",\"Contains @ Symbol\":\"No\",\"Uses HTTPS\":\"Yes\",\"Has Multiple Subdomains\":\"No\",\"Contains Hexadecimal\":\"No\",\"Contains Numbers in Domain\":\"No\",\"Contains Special Chars\":\"No\",\"Contains Random String\":\"No\",\"Suspicious TLD\":\"No\",\"Contains Brand Name\":\"No\",\"Brand Name Count\":0,\"Suspicious Words\":0,\"Domain Age\":\"7469 days\",\"Domain Registered\":\"Yes\",\"Domain Expiry\":\"2026-02-15 05:13:12\",\"Domain Status\":\"clientDeleteProhibited https:\\/\\/icann.org\\/epp#clientDeleteProhibited, clientTransferProhibited https:\\/\\/icann.org\\/epp#clientTransferProhibited, clientUpdateProhibited https:\\/\\/icann.org\\/epp#clientUpdateProhibited\",\"Domain Registrar\":\"MarkMonitor, Inc.\",\"Last Updated\":\"2025-01-14 10:06:34\",\"Domain Owner\":\"Google LLC\",\"WHOIS Server\":\"whois.markmonitor.com\",\"Nameservers\":\"NS1.GOOGLE.COM, NS2.GOOGLE.COM, NS3.GOOGLE.COM, NS4.GOOGLE.COM\",\"Domain ID\":\"142504053_DOMAIN_COM-VRSN\",\"Status Description\":\"Successfully processed\",\"Entropy Score\":3.19}', '{\"explanations\":[\"R1 AI Model: safe\"],\"safe_occurrences\":1,\"phishing_occurrences\":0,\"blacklist_status\":\"Not Blacklisted\",\"server_ip\":\"172.24.48.1\",\"asn\":\"Unknown\",\"geo\":{\"country\":\"Unknown\"},\"history\":[]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active\",\"Domain Registrar\":\"Google LLC\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"GOOGLE\"}'),
(111, 'https://www.youtube.com/', 9, 0, 15.00, '2025-07-29 05:45:02', 'LOW', '{\"URL Length\":24,\"Domain Length\":15,\"Path Length\":1,\"Query Length\":0,\"Dots in Domain\":2,\"Contains IP Address\":\"No\",\"Contains @ Symbol\":\"No\",\"Uses HTTPS\":\"Yes\",\"Has Multiple Subdomains\":\"No\",\"Contains Hexadecimal\":\"No\",\"Contains Numbers in Domain\":\"No\",\"Contains Special Chars\":\"No\",\"Contains Random String\":\"No\",\"Suspicious TLD\":\"No\",\"Contains Brand Name\":\"No\",\"Brand Name Count\":0,\"Suspicious Words\":0,\"Domain Age\":\"7469 days\",\"Domain Registered\":\"Yes\",\"Domain Expiry\":\"2026-02-15 05:13:12\",\"Domain Status\":\"clientDeleteProhibited https:\\/\\/icann.org\\/epp#clientDeleteProhibited, clientTransferProhibited https:\\/\\/icann.org\\/epp#clientTransferProhibited, clientUpdateProhibited https:\\/\\/icann.org\\/epp#clientUpdateProhibited\",\"Domain Registrar\":\"MarkMonitor, Inc.\",\"Last Updated\":\"2025-01-14 10:06:34\",\"Domain Owner\":\"Google LLC\",\"WHOIS Server\":\"whois.markmonitor.com\",\"Nameservers\":\"NS1.GOOGLE.COM, NS2.GOOGLE.COM, NS3.GOOGLE.COM, NS4.GOOGLE.COM\",\"Domain ID\":\"142504053_DOMAIN_COM-VRSN\",\"Status Description\":\"Successfully processed\",\"Entropy Score\":3.19}', '{\"explanations\":[\"R1 AI Model: safe\"],\"safe_occurrences\":1,\"phishing_occurrences\":0,\"blacklist_status\":\"Not Blacklisted\",\"server_ip\":\"172.24.48.1\",\"asn\":\"Unknown\",\"geo\":{\"country\":\"Unknown\"},\"history\":[]}', '{\"Domain Age\":\"Unknown\",\"Domain Status\":\"Active\",\"Domain Registrar\":\"Google LLC\",\"Domain Expiry\":\"Unknown\",\"Last Updated\":\"Unknown\",\"Nameservers\":\"GOOGLE\"}');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') DEFAULT 'user',
  `status` enum('active','inactive','suspended') DEFAULT 'active',
  `last_login` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role`, `status`, `last_login`, `created_at`) VALUES
(9, 'hamza1', 'iamcaano2@gmail.com', '$2y$10$r9K9DhaW8H7E/uALJ5KyPuEVHat6SU9SbrqMVyEZU4SgwMD6U7RGK', 'admin', 'active', '2025-08-01 01:35:57', '2025-07-24 19:34:51'),
(12, 'admin', 'admin@example.com', '$2y$10$VCKS/PuBpQKcdjelJAzn0eos8rj7OmuWzGqzECfBDJh6GBIyK2QoS', 'admin', 'active', NULL, '2025-07-31 22:57:03'),
(14, 'abdishakur', 'imhamza11111@yahoo.com', '$2y$10$2l.ZXfYwS4DBaUyfluJ9text3.uxIyp3Cg42/2kMoCszppuMmU/wG', 'admin', 'active', '2025-08-01 18:22:42', '2025-08-01 14:42:00'),
(15, 'yasi', 'yasir@gmail.com', '$2y$10$aGTlSm94KCRWdTRQXLDKbuiNls9aGxs99hc31ROjR.K7VgEgPP/t2', 'admin', 'active', '2025-08-01 22:42:15', '2025-08-01 19:41:14'),
(16, 'hello', 'hello2@gmail.com', '$2y$10$jroOc4/Q8NQHBqbDryOue.x1.sDF6PfP9UcFNWBABtKFUIBZtSfg2', 'admin', 'active', '2025-08-01 23:18:26', '2025-08-01 19:47:31'),
(17, 'ashraf', '1@gmail.com', '$2y$10$gGliuhCScss1TYPEWgXtv.toWisRVOI.s3VImal30DhgFMnRNyj8O', 'user', 'active', '2025-08-01 23:19:56', '2025-08-01 20:19:44');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `api_keys`
--
ALTER TABLE `api_keys`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `api_key` (`api_key`),
  ADD KEY `idx_api_keys_user` (`user_id`);

--
-- Indexes for table `domain_blacklist`
--
ALTER TABLE `domain_blacklist`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `domain_reports`
--
ALTER TABLE `domain_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reported_by` (`reported_by`),
  ADD KEY `idx_domain` (`domain`),
  ADD KEY `idx_domain_reports_date` (`report_date`);

--
-- Indexes for table `scanned_domains`
--
ALTER TABLE `scanned_domains`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_domain` (`domain`),
  ADD KEY `idx_last_scan_date` (`last_scan_date`),
  ADD KEY `idx_is_blacklisted` (`is_blacklisted`);

--
-- Indexes for table `url_scans`
--
ALTER TABLE `url_scans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_url_scans_user` (`user_id`),
  ADD KEY `idx_url_scans_date` (`scan_date`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `api_keys`
--
ALTER TABLE `api_keys`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `domain_blacklist`
--
ALTER TABLE `domain_blacklist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `domain_reports`
--
ALTER TABLE `domain_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=205654;

--
-- AUTO_INCREMENT for table `scanned_domains`
--
ALTER TABLE `scanned_domains`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `url_scans`
--
ALTER TABLE `url_scans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `api_keys`
--
ALTER TABLE `api_keys`
  ADD CONSTRAINT `api_keys_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `domain_reports`
--
ALTER TABLE `domain_reports`
  ADD CONSTRAINT `domain_reports_ibfk_1` FOREIGN KEY (`reported_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `url_scans`
--
ALTER TABLE `url_scans`
  ADD CONSTRAINT `url_scans_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
