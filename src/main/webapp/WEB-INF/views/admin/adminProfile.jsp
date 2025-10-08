<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Profile - Inventory Management</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .profile-container {
            max-width: 700px;
            margin: 40px auto;
            background: white;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .profile-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 40px;
            text-align: center;
        }
        .profile-avatar {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background: white;
            color: #667eea;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 48px;
            margin: 0 auto 20px;
            border: 4px solid rgba(255,255,255,0.3);
        }
        .profile-body {
            padding: 40px;
        }
        .info-card {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
            border-left: 4px solid #667eea;
        }
        .info-label {
            font-weight: 600;
            color: #6c757d;
            font-size: 14px;
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .info-value {
            font-size: 18px;
            color: #212529;
            font-weight: 500;
        }
        .btn-back {
            color: #667eea;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            margin-bottom: 20px;
            font-weight: 500;
            transition: all 0.3s;
        }
        .btn-back:hover {
            color: #764ba2;
            text-decoration: none;
            transform: translateX(-5px);
        }
        .badge-role {
            background: rgba(255,255,255,0.3);
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 14px;
        }
        .loading {
            text-align: center;
            padding: 40px;
            color: #6c757d;
        }
        .error-message {
            text-align: center;
            padding: 40px;
            color: #dc3545;
        }
        .skeleton {
            background: linear-gradient(90deg, #f0f0f0 25%, #e0e0e0 50%, #f0f0f0 75%);
            background-size: 200% 100%;
            animation: loading 1.5s infinite;
            border-radius: 4px;
            height: 20px;
        }
        @keyframes loading {
            0% { background-position: 200% 0; }
            100% { background-position: -200% 0; }
        }
    </style>
</head>
<body>
    <div class="container">
        <a href="${pageContext.request.contextPath}/admin/home" class="btn-back">
            <i class="fas fa-arrow-left mr-2"></i> Back to Dashboard
        </a>
        
        <div class="profile-container">
            <div class="profile-header">
                <div class="profile-avatar">
                    <i class="fas fa-user"></i>
                </div>
                <h2 class="mb-2" id="header-username">
                    <div class="skeleton" style="width: 150px; margin: 0 auto;"></div>
                </h2>
                <span class="badge-role" id="header-role">
                    <i class="fas fa-shield-alt mr-1"></i> <span class="skeleton" style="width: 60px; display: inline-block; vertical-align: middle;"></span>
                </span>
            </div>
            
            <div class="profile-body">
                <div id="error-container" class="error-message" style="display: none;">
                    <i class="fas fa-exclamation-triangle fa-3x mb-3"></i>
                    <h5>Failed to load profile</h5>
                    <p id="error-text"></p>
                    <button class="btn btn-primary" onclick="loadProfile()">
                        <i class="fas fa-redo mr-2"></i>Retry
                    </button>
                </div>
                
                <div id="profile-content">
                    <div class="info-card">
                        <div class="info-label">
                            <i class="fas fa-user mr-2"></i>Username
                        </div>
                        <div class="info-value" id="username">
                            <div class="skeleton"></div>
                        </div>
                    </div>
                    
                    <div class="info-card">
                        <div class="info-label">
                            <i class="fas fa-envelope mr-2"></i>Email
                        </div>
                        <div class="info-value" id="email">
                            <div class="skeleton"></div>
                        </div>
                    </div>
                    
                    <div class="info-card">
                        <div class="info-label">
                            <i class="fas fa-phone mr-2"></i>Phone Number
                        </div>
                        <div class="info-value" id="phone">
                            <div class="skeleton"></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    
    <script>
    function loadProfile() {
        const token = localStorage.getItem('jwtToken');
        console.log('Token from localStorage:', token);

        if (!token) {
            showError('No authentication token found. Please login again.');
            setTimeout(() => {
                window.location.href = '${pageContext.request.contextPath}/login';
            }, 2000);
            return;
        }

        $.ajax({
            url: '${pageContext.request.contextPath}/api/admin/profile', // REST endpoint
            type: 'GET',
            headers: {
                'Authorization': 'Bearer ' + token
            },
            success: function(data) {
                console.log('Profile data received:', data);

                $('#header-username').text(data.username);
                $('#header-role').html('<i class="fas fa-shield-alt mr-1"></i> ' + data.role);
                $('#username').text(data.username);
                $('#email').text(data.email || 'Not set');
                $('#phone').text(data.phone || 'Not set');

                $('#profile-content').show();
                $('#error-container').hide();
            },
            error: function(xhr) {
                console.error('Error loading profile:', xhr);

                let errorMsg = 'Failed to load profile data.';

                if (xhr.status === 401) {
                    errorMsg = 'Session expired. Please login again.';
                    setTimeout(() => {
                        localStorage.removeItem('jwtToken');
                        window.location.href = '${pageContext.request.contextPath}/login';
                    }, 2000);
                } else if (xhr.responseJSON && xhr.responseJSON.error) {
                    errorMsg = xhr.responseJSON.error;
                }

                showError(errorMsg);
            }
        });
    }

    function showError(message) {
        $('#error-text').text(message);
        $('#error-container').show();
        $('#profile-content').hide();
    }

    $(document).ready(function() {
        loadProfile();
    });
</script>

</body>
</html>