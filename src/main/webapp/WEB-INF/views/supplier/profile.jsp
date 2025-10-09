<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

<style>
    :root {
        --primary: #4A90E2;
        --success: #7ED321;
        --warning: #F5A623;
        --danger: #D0021B;
        --light-bg: #F8FAFB;
        --dark-text: #2C3E50;
        --border: #E1E8ED;
    }
    
    body {
        background: var(--light-bg);
        font-family: 'Inter', sans-serif;
        color: var(--dark-text);
        margin: 0;
    }
    
    .sidebar {
        position: fixed;
        left: 0;
        top: 0;
        width: 60px;
        height: 100vh;
        background: linear-gradient(180deg, #667eea 0%, #764ba2 100%);
        display: flex;
        flex-direction: column;
        align-items: center;
        padding: 20px 0;
        z-index: 1000;
    }
    
    .sidebar-icon {
        width: 40px;
        height: 40px;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        font-size: 1.2rem;
        margin: 10px 0;
        cursor: pointer;
        border-radius: 8px;
        transition: background 0.2s;
    }
    
    .sidebar-icon:hover, .sidebar-icon.active {
        background: rgba(255,255,255,0.2);
    }
    
    .main-container {
        margin-left: 60px;
    }
    
    .top-bar {
        background: white;
        padding: 20px 30px;
        border-bottom: 1px solid var(--border);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    
    .page-title h1 {
        margin: 0;
        font-size: 1.5rem;
        color: var(--dark-text);
        font-weight: 600;
    }
    
    .content-area {
        padding: 30px;
        max-width: 1200px;
        margin: 0 auto;
    }
    
    .profile-grid {
        display: grid;
        grid-template-columns: 300px 1fr;
        gap: 30px;
    }
    
    .profile-sidebar {
        background: white;
        border-radius: 12px;
        padding: 30px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        height: fit-content;
    }
    
    .profile-avatar {
        width: 120px;
        height: 120px;
        border-radius: 50%;
        background: linear-gradient(135deg, var(--primary) 0%, #667eea 100%);
        margin: 0 auto 20px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 3rem;
        color: white;
        font-weight: 700;
    }
    
    .profile-name {
        text-align: center;
        margin-bottom: 10px;
    }
    
    .profile-name h2 {
        margin: 0;
        font-size: 1.3rem;
        color: var(--dark-text);
    }
    
    .profile-role {
        text-align: center;
        color: #7F8C8D;
        font-size: 0.9rem;
        margin-bottom: 20px;
    }
    
    .profile-stats {
        display: grid;
        grid-template-columns: 1fr;
        gap: 15px;
        margin-top: 20px;
    }
    
    .stat-box {
        text-align: center;
        padding: 15px;
        background: var(--light-bg);
        border-radius: 8px;
    }
    
    .stat-value {
        font-size: 1.5rem;
        font-weight: 700;
        color: var(--primary);
    }
    
    .stat-label {
        font-size: 0.75rem;
        color: #7F8C8D;
        text-transform: uppercase;
    }
    
    .profile-content {
        background: white;
        border-radius: 12px;
        padding: 40px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.08);
    }
    
    .tabs {
        display: flex;
        gap: 10px;
        border-bottom: 2px solid var(--border);
        margin-bottom: 30px;
    }
    
    .tab {
        padding: 12px 24px;
        cursor: pointer;
        border-bottom: 3px solid transparent;
        margin-bottom: -2px;
        font-weight: 600;
        color: #7F8C8D;
        transition: all 0.2s;
    }
    
    .tab.active {
        color: var(--primary);
        border-bottom-color: var(--primary);
    }
    
    .tab-content {
        display: none;
    }
    
    .tab-content.active {
        display: block;
    }
    
    .alert {
        padding: 15px 20px;
        border-radius: 8px;
        margin-bottom: 20px;
        display: none;
        align-items: center;
        gap: 10px;
    }
    
    .alert.show {
        display: flex;
    }
    
    .alert-success {
        background: #E8F5E9;
        color: #2E7D32;
        border: 1px solid #C8E6C9;
    }
    
    .alert-danger {
        background: #FFEBEE;
        color: #C62828;
        border: 1px solid #FFCDD2;
    }
    
    .form-group {
        margin-bottom: 25px;
    }
    
    .form-label {
        display: block;
        font-weight: 600;
        margin-bottom: 8px;
        color: var(--dark-text);
        font-size: 0.9rem;
    }
    
    .form-control {
        width: 100%;
        padding: 12px 15px;
        border: 2px solid var(--border);
        border-radius: 8px;
        font-size: 0.95rem;
        transition: border-color 0.2s;
        background: #F8FAFB;
    }
    
    .form-control:focus {
        outline: none;
        border-color: var(--primary);
    }
    
    .form-control:disabled {
        background: #F0F3F5;
        color: #7F8C8D;
        cursor: not-allowed;
    }
    
    .btn {
        padding: 12px 30px;
        border-radius: 8px;
        font-weight: 600;
        cursor: pointer;
        border: none;
        font-size: 0.95rem;
        transition: all 0.2s;
        display: inline-flex;
        align-items: center;
        gap: 8px;
    }
    
    .btn-primary {
        background: var(--primary);
        color: white;
    }
    
    .btn-primary:hover {
        background: #357ABD;
    }
    
    .btn-primary:disabled {
        background: #B0BEC5;
        cursor: not-allowed;
    }
    
    .form-actions {
        display: flex;
        gap: 15px;
        justify-content: flex-end;
        margin-top: 30px;
        padding-top: 30px;
        border-top: 1px solid var(--border);
    }
    
    
    .info-row {
        display: flex;
        justify-content: space-between;
        padding: 15px 0;
        border-bottom: 1px solid var(--border);
    }
    
    .info-row:last-child {
        border-bottom: none;
    }
    
    .info-label {
        font-weight: 600;
        color: #7F8C8D;
        font-size: 0.9rem;
    }
    
    .info-value {
        color: var(--dark-text);
        font-size: 0.95rem;
    }
    
    @media (max-width: 968px) {
        .profile-grid {
            grid-template-columns: 1fr;
        }
    }
</style>

<div class="sidebar">
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/products'" title="Products">
        <i class="fas fa-box"></i>
    </div>
    <div class="sidebar-icon active" title="Profile">
        <i class="fas fa-user-cog"></i>
    </div>
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/home'" title="Dashboard">
        <i class="fas fa-home"></i>
    </div>
</div>

<div class="main-container">
    <div class="top-bar">
        <div class="page-title">
            <h1><i class="fas fa-user-circle"></i> Account Settings</h1>
        </div>
        <a href="/inventory-management/supplier/home" style="text-decoration: none; color: var(--dark-text); font-weight: 600;">
            <i class="fas fa-times"></i>
        </a>
    </div>
    
    <div class="content-area">
        <div class="profile-grid">
            <!-- Left Sidebar -->
            <div class="profile-sidebar">
                <div class="profile-avatar" id="avatar-display">S</div>
                <div class="profile-name">
                    <h2 id="supplier-name-display"></h2>
                </div>
                <div class="profile-role">Supplier Account</div>
                
                <div class="profile-stats">
                    <div class="stat-box">
                        <div class="stat-value" id="total-products-stat"></div>
                        <div class="stat-label">Products</div>
                    </div>
                </div>
            </div>
            
            <!-- Right Content -->
            <div class="profile-content">
                <div class="tabs">
                    <div class="tab active" onclick="switchTab('profile')">
                        <i class="fas fa-user"></i> Profile Information
                    </div>
                    
                </div>
                
                <!-- Profile Tab -->
                <div id="profile-tab" class="tab-content active">
                    <div id="profile-message"></div>
                    
                    <div class="info-row">
                        <span class="info-label">Username</span>
                        <span class="info-value" id="username-value">-</span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Company Name</span>
                        <span class="info-value" id="company-name-value">-</span>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Email Address</span>
                        <span class="info-value" id="email-value">-</span>
                    </div>
                </div>

            </div>
        </div>
    </div>
</div>

<script>
$(document).ready(function() {
    loadSupplierProfile();
    loadStats();
    
});

function loadSupplierProfile() {
    const jwtToken = localStorage.getItem('jwtToken');
    
    if (!jwtToken) {
        showMessage('profile-message', 'Authentication required. Please login.', 'danger');
        setTimeout(() => {
            window.location.href = '/inventory-management/login';
        }, 2000);
        return;
    }
    
    $.ajax({
        url: '/inventory-management/api/supplier/profile',
        type: 'GET',
        headers: {
            'Authorization': 'Bearer ' + jwtToken
        },
        success: function(data) {
            // Update profile information
            console.log(data);
            $('#username-value').text(data.username || '-');
            $('#company-name-value').text(data.supplierName || '-');
            $('#email-value').text(data.email || '-');
            
            // Update sidebar
            var displayName = data.companyName || data.username || 'Supplier';
            $('#supplier-name-display').text(displayName);
            $('#avatar-display').text(displayName.charAt(0).toUpperCase());
        },
        error: function(xhr) {
            var errorMsg = 'Error loading profile';
            if (xhr.responseJSON && xhr.responseJSON.message) {
                errorMsg = xhr.responseJSON.message;
            }
            showMessage('profile-message', errorMsg, 'danger');
        }
    });
}

function loadStats() {
    const jwtToken = localStorage.getItem('jwtToken');
    
    $.ajax({
        url: '/inventory-management/api/supplier/products',
        type: 'GET',
        headers: {
            'Authorization': 'Bearer ' + jwtToken
        },
        success: function(products) {
            $('#total-products-stat').text(products.length);
        },
        error: function() {
            $('#total-products-stat').text('0');
        }
    });
}


function switchTab(tab) {
    $('.tab').removeClass('active');
    $('.tab-content').removeClass('active');
    
    if (tab === 'profile') {
        $('.tab:first').addClass('active');
        $('#profile-tab').addClass('active');
    } else {
        $('.tab:last').addClass('active');
    }
}


function showMessage(containerId, msg, type) {
    var icon = type === 'success' ? 'fa-check-circle' : 'fa-exclamation-circle';
    var html = '<div class="alert alert-' + type + ' show">' +
               '<i class="fas ' + icon + '"></i>' +
               '<span>' + msg + '</span>' +
               '</div>';
    $('#' + containerId).html(html);
    
    setTimeout(function() {
        $('#' + containerId + ' .alert').removeClass('show');
        setTimeout(function() {
            $('#' + containerId).empty();
        }, 300);
    }, 5000);
}
</script>

<%@ include file="/WEB-INF/views/fragments/footer.jsp" %>