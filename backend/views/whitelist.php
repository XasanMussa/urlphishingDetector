<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Domain Whitelist - URL Phishing Detection</title>
    <link rel="stylesheet" href="/url_phishing_project/public/assets/css/style.css">
    <link rel="stylesheet" href="/url_phishing_project/public/assets/css/dashboard.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
</head>
<body>
    <div class="dashboard-container">
        <!-- Sidebar -->
        <div class="sidebar">
            <div class="logo">
                <h2>URL Scanner</h2>
            </div>
            <nav>
                <a href="/url_phishing_project/public/dashboard">
                    <i class="fas fa-home"></i> Dashboard
                </a>
                <a href="/url_phishing_project/public/predict">
                    <i class="fas fa-search"></i> Scan URL
                </a>
                <a href="/url_phishing_project/public/report">
                    <i class="fas fa-history"></i> Scan History
                </a>
                <a href="/url_phishing_project/public/blacklist">
                    <i class="fas fa-ban"></i> Domain Blacklist
                </a>
                <a href="/url_phishing_project/public/whitelist" class="active">
                    <i class="fas fa-check-circle"></i> Domain Whitelist
                </a>
                <?php if (isset($_SESSION['role']) && $_SESSION['role'] === 'admin'): ?>
                <a href="/url_phishing_project/public/admin/users">
                    <i class="fas fa-users"></i> Manage Users
                </a>
                <?php endif; ?>
                <a href="/url_phishing_project/public/logout.php">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </nav>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <header>
                <h1>Domain Whitelist</h1>
            </header>

            <!-- Display Messages -->
            <?php if (isset($_SESSION['success'])): ?>
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="fas fa-check-circle me-2"></i>
                    <?php echo htmlspecialchars($_SESSION['success']); ?>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <?php unset($_SESSION['success']); ?>
            <?php endif; ?>

            <?php if (isset($_SESSION['error'])): ?>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="fas fa-exclamation-triangle me-2"></i>
                    <?php echo htmlspecialchars($_SESSION['error']); ?>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                <?php unset($_SESSION['error']); ?>
            <?php endif; ?>

            <!-- Add Domain Form - Only for Admins -->
            <?php if (isset($_SESSION['role']) && $_SESSION['role'] === 'admin'): ?>
            <div class="card mb-4">
                <div class="card-body">
                    <h5 class="card-title">Add Domain to Whitelist</h5>
                    <form action="/url_phishing_project/public/whitelist" method="post" class="row g-3">
                        <input type="hidden" name="action" value="add">
                        <div class="col-md-6">
                            <label class="form-label">Domain Name</label>
                            <input type="text" class="form-control" name="domain" required 
                                   placeholder="example.com">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Reason</label>
                            <select class="form-select" name="reason" required>
                                <option value="">Select reason...</option>
                                <option value="legitimate">Legitimate Website</option>
                                <option value="trusted">Trusted Source</option>
                                <option value="verified">Verified Safe</option>
                                <option value="false_positive">False Positive</option>
                                <option value="other">Other</option>
                            </select>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label">&nbsp;</label>
                            <button type="submit" class="btn btn-success d-block w-100">Add Domain</button>
                        </div>
                    </form>
                </div>
            </div>
            <?php else: ?>
            <div class="alert alert-info mb-4">
                <i class="fas fa-info-circle me-2"></i>
                <strong>Note:</strong> Only administrators can add domains to the whitelist. Regular users can view the whitelisted domains below.
            </div>
            <?php endif; ?>

            <!-- Whitelisted Domains Table -->
            <div class="table-responsive">
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th>Domain</th>
                            <th>Reason</th>
                            <th>Added By</th>
                            <th>Added Date</th>
                            <?php if (isset($_SESSION['role']) && $_SESSION['role'] === 'admin'): ?>
                            <th>Actions</th>
                            <?php endif; ?>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if (!empty($whitelistedDomains)): ?>
                            <?php foreach ($whitelistedDomains as $domain): ?>
                            <tr>
                                <td>
                                    <i class="fas fa-check-circle text-success me-2"></i>
                                    <?php echo htmlspecialchars($domain['domain']); ?>
                                </td>
                                <td><?php echo htmlspecialchars($domain['reason']); ?></td>
                                <td><?php echo htmlspecialchars($domain['added_by']); ?></td>
                                <td><?php 
                                    $createdAt = $domain['added_date'] ?? null;
                                    if ($createdAt && strtotime($createdAt)) {
                                        echo date('M d, Y H:i', strtotime($createdAt));
                                    } else {
                                        echo 'Unknown Date';
                                    }
                                ?></td>
                                <?php if (isset($_SESSION['role']) && $_SESSION['role'] === 'admin'): ?>
                                <td>
                                    <form action="/url_phishing_project/public/whitelist" method="post" style="display: inline;" 
                                          onsubmit="return confirm('Are you sure you want to remove this domain from the whitelist?');">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="domain_id" value="<?php echo $domain['id']; ?>">
                                        <button type="submit" class="btn btn-danger btn-sm">
                                            <i class="fas fa-trash"></i> Delete
                                        </button>
                                    </form>
                                </td>
                                <?php endif; ?>
                            </tr>
                            <?php endforeach; ?>
                        <?php else: ?>
                            <tr>
                                <td colspan="<?php echo isset($_SESSION['role']) && $_SESSION['role'] === 'admin' ? '5' : '4'; ?>" class="text-center">
                                    <div class="py-4">
                                        <i class="fas fa-check-circle text-muted" style="font-size: 3rem;"></i>
                                        <h5 class="mt-3 text-muted">No Whitelisted Domains</h5>
                                        <p class="text-muted">No domains have been whitelisted yet.</p>
                                    </div>
                                </td>
                            </tr>
                        <?php endif; ?>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
