<%--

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
        grid-template-columns: 1fr 1fr;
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
        display: flex;
        align-items: center;
        gap: 10px;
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
    }
    
    .form-control:focus {
        outline: none;
        border-color: var(--primary);
    }
    
    .form-row {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 20px;
    }
    
    textarea.form-control {
        resize: vertical;
        min-height: 100px;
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
    
    .btn-secondary {
        background: white;
        color: var(--dark-text);
        border: 1px solid var(--border);
    }
    
    .form-actions {
        display: flex;
        gap: 15px;
        justify-content: flex-end;
        margin-top: 30px;
        padding-top: 30px;
        border-top: 1px solid var(--border);
    }
    
    .password-field {
        position: relative;
    }
    
    .toggle-password {
        position: absolute;
        right: 15px;
        top: 50%;
        transform: translateY(-50%);
        cursor: pointer;
        color: #7F8C8D;
    }
</style>

<div class="sidebar">
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/products'" title="Products">
        <i class="fas fa-box"></i>
    </div>
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/inventory'" title="Inventory">
        <i class="fas fa-chart-line"></i>
    </div>
    <div class="sidebar-icon active" title="Profile">
        <i class="fas fa-user-cog"></i>
    </div>
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/home'" title="Dashboard" style="margin-top: auto;">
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
                    <h2 id="supplier-name-display">Loading...</h2>
                </div>
                <div class="profile-role">Supplier Account</div>
                
                <div class="profile-stats">
                    <div class="stat-box">
                        <div class="stat-value" id="total-products-stat">0</div>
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
                    <div class="tab" onclick="switchTab('password')">
                        <i class="fas fa-lock"></i> Change Password
                    </div>
                </div>
                
                <!-- Profile Tab -->
                <div id="profile-tab" class="tab-content active">
                    <div id="profile-message"></div>
                    
                    <form id="profile-form">
                        <input type="hidden" id="supplier-id">
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label class="form-label">Company Name</label>
                                <input type="text" class="form-control" id="company-name">
                            </div>
                            
                            <div class="form-group">
                                <label class="form-label">Email Address</label>
                                <input type="email" class="form-control" id="email">
                            </div>
                        </div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label class="form-label">Contact Person</label>
                                <input type="text" class="form-control" id="contact-name">
                            </div>
                            
                            <div class="form-group">
                                <label class="form-label">Phone Number</label>
                                <input type="text" class="form-control" id="phone">
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Address</label>
                            <textarea class="form-control" id="address" rows="3"></textarea>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Contact Information</label>
                            <textarea class="form-control" id="contact-info" rows="2" placeholder="Additional contact details..."></textarea>
                        </div>
                        
                        <div class="form-actions">
                            <button type="button" class="btn btn-secondary" onclick="loadSupplierProfile()">
                                <i class="fas fa-undo"></i> Reset
                            </button>
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save"></i> Save Profile
                            </button>
                        </div>
                    </form>
                </div>
                
                <!-- Password Tab -->
                <div id="password-tab" class="tab-content">
                    <div id="password-message"></div>
                    
                    <form id="password-form">
                        <div class="form-group">
                            <label class="form-label">Current Password</label>
                            <div class="password-field">
                                <input type="password" class="form-control" id="current-password" required>
                                <i class="fas fa-eye toggle-password" onclick="togglePassword('current-password')"></i>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">New Password</label>
                            <div class="password-field">
                                <input type="password" class="form-control" id="new-password" required>
                                <i class="fas fa-eye toggle-password" onclick="togglePassword('new-password')"></i>
                            </div>
                            <small style="color: #7F8C8D;">Minimum 8 characters</small>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Confirm New Password</label>
                            <div class="password-field">
                                <input type="password" class="form-control" id="confirm-password" required>
                                <i class="fas fa-eye toggle-password" onclick="togglePassword('confirm-password')"></i>
                            </div>
                        </div>
                        
                        <div class="form-actions">

                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-key"></i> Change Password
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
var currentSupplier = null;

$(document).ready(function() {
    getCurrentUser();
    
    $('#profile-form').on('submit', function(e) {
        e.preventDefault();
        updateProfile();
    });
    
    $('#password-form').on('submit', function(e) {
        e.preventDefault();
        changePassword();
    });
});

function getCurrentUser() {
    $.ajax({
        url: '/inventory-management/api/user/current',
        type: 'GET',
        success: function(user) {
            if (user && user.supplier) {
                currentSupplier = user.supplier;
                loadSupplierProfile();
                loadStats();
            } else {
                showMessage('profile-message', 'Supplier information not available', 'danger');
            }
        },
        error: function() {
            showMessage('profile-message', 'Error loading user information', 'danger');
        }
    });
}

function loadSupplierProfile() {
    if (!currentSupplier) return;
    
    $.ajax({
        url: '/inventory-management/api/suppliers/' + currentSupplier.id,
        type: 'GET',
        success: function(supplier) {
            $('#supplier-id').val(supplier.id);
            $('#company-name').val(supplier.companyName || '');
            $('#email').val(supplier.email || '');
            $('#contact-name').val(supplier.name || '');
            $('#phone').val(supplier.phone || '');
            $('#address').val(supplier.address || '');
            $('#contact-info').val(supplier.contactInfo || '');
            
            var displayName = supplier.companyName || supplier.name || 'Supplier';
            $('#supplier-name-display').text(displayName);
            $('#avatar-display').text(displayName.charAt(0).toUpperCase());
        },
        error: function() {
            showMessage('profile-message', 'Error loading profile', 'danger');
        }
    });
}

function updateProfile() {
    var supplierId = $('#supplier-id').val();
    
    var data = {
        name: $('#contact-name').val(),
        companyName: $('#company-name').val(),
        email: $('#email').val(),
        phone: $('#phone').val(),
        address: $('#address').val(),
        contactInfo: $('#contact-info').val()
    };
    
    $.ajax({
        url: '/inventory-management/api/admin/suppliers/' + supplierId,
        type: 'PUT',
        contentType: 'application/json',
        data: JSON.stringify(data),
        success: function() {
            showMessage('profile-message', 'Profile updated successfully!', 'success');
            loadSupplierProfile();
        },
        error: function(xhr) {
            var errorMsg = xhr.responseJSON && xhr.responseJSON.message ? 
                          xhr.responseJSON.message : 'Error updating profile';
            showMessage('profile-message', errorMsg, 'danger');
        }
    });
}

function changePassword() {
    var currentPwd = $('#current-password').val();
    var newPwd = $('#new-password').val();
    var confirmPwd = $('#confirm-password').val();
    
    if (newPwd !== confirmPwd) {
        showMessage('password-message', 'New passwords do not match', 'danger');
        return;
    }
    
    if (newPwd.length < 8) {
        showMessage('password-message', 'Password must be at least 8 characters', 'danger');
        return;
    }
    
    var data = {
        currentPassword: currentPwd,
        newPassword: newPwd
    };
    
    $.ajax({
        url: '/inventory-management/api/user/change-password',
        type: 'POST',
        contentType: 'application/json',
        data: JSON.stringify(data),
        success: function() {
            showMessage('password-message', 'Password changed successfully!', 'success');
            $('#password-form')[0].reset();
        },
        error: function(xhr) {
            var errorMsg = xhr.responseJSON && xhr.responseJSON.message ? 
                          xhr.responseJSON.message : 'Error changing password';
            showMessage('password-message', errorMsg, 'danger');
        }
    });
}

function loadStats() {
    $.ajax({
        url: '/inventory-management/api/supplier/products',
        type: 'GET',
        success: function(products) {
            $('#total-products-stat').text(products.length);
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
        $('#password-tab').addClass('active');
    }
}

function togglePassword(fieldId) {
    var field = $('#' + fieldId);
    var icon = field.siblings('.toggle-password');
    
    if (field.attr('type') === 'password') {
        field.attr('type', 'text');
        icon.removeClass('fa-eye').addClass('fa-eye-slash');
    } else {
        field.attr('type', 'password');
        icon.removeClass('fa-eye-slash').addClass('fa-eye');
    }
}

function showMessage(containerId, msg, type) {
    var icon = type === 'success' ? 'fa-check-circle' : 'fa-exclamation-circle';
    var html = '<div class="alert alert-' + type + '">' +
               '<i class="fas ' + icon + '"></i>' +
               '<span>' + msg + '</span>' +
               '</div>';
    $('#' + containerId).html(html);
    
    setTimeout(function() {
        $('#' + containerId).fadeOut(function() {
            $(this).empty().show();
        });
    }, 5000);
}
</script>

<%@ include file="/WEB-INF/views/fragments/footer.jsp" %>


--%>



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
    
    .password-field {
        position: relative;
    }
    
    .toggle-password {
        position: absolute;
        right: 15px;
        top: 50%;
        transform: translateY(-50%);
        cursor: pointer;
        color: #7F8C8D;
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
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/inventory'" title="Inventory">
        <i class="fas fa-chart-line"></i>
    </div>
    <div class="sidebar-icon active" title="Profile">
        <i class="fas fa-user-cog"></i>
    </div>
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/home'" title="Dashboard" style="margin-top: auto;">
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
                    <div class="tab" onclick="switchTab('password')">
                        <i class="fas fa-lock"></i> Change Password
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
                
                <!-- Password Tab -->
                <div id="password-tab" class="tab-content">
                    <div id="password-message"></div>
                    
                    <form id="password-form">
                        <div class="form-group">
                            <label class="form-label">Current Password</label>
                            <div class="password-field">
                                <input type="password" class="form-control" id="current-password" required>
                                <i class="fas fa-eye toggle-password" onclick="togglePassword('current-password')"></i>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">New Password</label>
                            <div class="password-field">
                                <input type="password" class="form-control" id="new-password" required>
                                <i class="fas fa-eye toggle-password" onclick="togglePassword('new-password')"></i>
                            </div>
                            <small style="color: #7F8C8D;">Minimum 8 characters</small>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">Confirm New Password</label>
                            <div class="password-field">
                                <input type="password" class="form-control" id="confirm-password" required>
                                <i class="fas fa-eye toggle-password" onclick="togglePassword('confirm-password')"></i>
                            </div>
                        </div>
                        
                        <div class="form-actions">
                            <button type="submit" class="btn btn-primary" id="change-password-btn">
                                <i class="fas fa-key"></i> Change Password
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
$(document).ready(function() {
    loadSupplierProfile();
    loadStats();
    
    $('#password-form').on('submit', function(e) {
        e.preventDefault();
        changePassword();
    });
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
            $('#username-value').text(data.username || '-');
            $('#company-name-value').text(data.companyName || '-');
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

function changePassword() {
    var currentPwd = $('#current-password').val();
    var newPwd = $('#new-password').val();
    var confirmPwd = $('#confirm-password').val();
    
    if (newPwd !== confirmPwd) {
        showMessage('password-message', 'New passwords do not match', 'danger');
        return;
    }
    
    if (newPwd.length < 8) {
        showMessage('password-message', 'Password must be at least 8 characters', 'danger');
        return;
    }
    
    var data = {
        currentPassword: currentPwd,
        newPassword: newPwd
    };
    
    const jwtToken = localStorage.getItem('jwtToken');
    
    $('#change-password-btn').prop('disabled', true);
    
    $.ajax({
        url: '/inventory-management/api/supplier/change-password',
        type: 'POST',
        headers: {
            'Authorization': 'Bearer ' + jwtToken,
            'Content-Type': 'application/json'
        },
        data: JSON.stringify(data),
        success: function() {
            showMessage('password-message', 'Password changed successfully!', 'success');
            $('#password-form')[0].reset();
            $('#change-password-btn').prop('disabled', false);
        },
        error: function(xhr) {
            $('#change-password-btn').prop('disabled', false);
            var errorMsg = xhr.responseJSON && xhr.responseJSON.message ? 
                          xhr.responseJSON.message : 'Error changing password';
            showMessage('password-message', errorMsg, 'danger');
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
        $('#password-tab').addClass('active');
    }
}

function togglePassword(fieldId) {
    var field = $('#' + fieldId);
    var icon = field.siblings('.toggle-password');
    
    if (field.attr('type') === 'password') {
        field.attr('type', 'text');
        icon.removeClass('fa-eye').addClass('fa-eye-slash');
    } else {
        field.attr('type', 'password');
        icon.removeClass('fa-eye-slash').addClass('fa-eye');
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