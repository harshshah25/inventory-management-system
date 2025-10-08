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
        padding: 0;
    }
    
    .top-bar {
        background: white;
        padding: 20px 30px;
        border-bottom: 1px solid var(--border);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    
    .page-title-section h1 {
        margin: 0;
        font-size: 1.5rem;
        color: var(--dark-text);
        font-weight: 600;
    }
    
    .breadcrumb {
        display: flex;
        align-items: center;
        gap: 8px;
        font-size: 0.9rem;
        color: #7F8C8D;
        margin-top: 5px;
    }
    
    .breadcrumb a {
        color: var(--primary);
        text-decoration: none;
    }
    
    .breadcrumb a:hover {
        text-decoration: underline;
    }
    
    .top-bar-actions {
        display: flex;
        gap: 15px;
        align-items: center;
    }
    
    .content-area {
        padding: 30px;
        max-width: 900px;
        margin: 0 auto;
    }
    
    .form-card {
        background: white;
        border-radius: 10px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        padding: 30px;
    }
    
    .form-header {
        margin-bottom: 25px;
        padding-bottom: 15px;
        border-bottom: 2px solid var(--border);
    }
    
    .form-header h2 {
        margin: 0;
        font-size: 1.3rem;
        color: var(--dark-text);
    }
    
    .form-group {
        margin-bottom: 20px;
    }
    
    .form-label {
        display: block;
        margin-bottom: 8px;
        font-weight: 600;
        font-size: 0.9rem;
        color: var(--dark-text);
    }
    
    .required {
        color: var(--danger);
        margin-left: 3px;
    }
    
    .form-input, .form-textarea {
        width: 100%;
        padding: 12px 15px;
        border: 1px solid var(--border);
        border-radius: 8px;
        font-size: 0.95rem;
        font-family: inherit;
        transition: border-color 0.2s;
        box-sizing: border-box;
    }
    
    .form-input:focus, .form-textarea:focus {
        outline: none;
        border-color: var(--primary);
        box-shadow: 0 0 0 3px rgba(74, 144, 226, 0.1);
    }
    
    .form-input.error {
        border-color: var(--danger);
    }
    
    .form-textarea {
        min-height: 100px;
        resize: vertical;
    }
    
    .error-message {
        color: var(--danger);
        font-size: 0.85rem;
        margin-top: 5px;
        display: none;
    }
    
    .error-message.show {
        display: block;
    }
    
    .form-actions {
        display: flex;
        gap: 15px;
        justify-content: flex-end;
        margin-top: 30px;
        padding-top: 20px;
        border-top: 1px solid var(--border);
    }
    
    .btn {
        padding: 12px 24px;
        border: none;
        border-radius: 8px;
        font-weight: 600;
        font-size: 0.95rem;
        cursor: pointer;
        display: inline-flex;
        align-items: center;
        gap: 8px;
        transition: all 0.2s;
        text-decoration: none;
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
    
    .btn-secondary {
        background: #E1E8ED;
        color: var(--dark-text);
    }
    
    .btn-secondary:hover {
        background: #CFD8DC;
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
        border: 1px solid #7ED321;
    }
    
    .alert-error {
        background: #FFEBEE;
        color: #C62828;
        border: 1px solid var(--danger);
    }
    
    .alert-info {
        background: #E3F2FD;
        color: #1976D2;
        border: 1px solid var(--primary);
    }
    
    .loading-overlay {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0, 0, 0, 0.5);
        display: none;
        align-items: center;
        justify-content: center;
        z-index: 9999;
    }
    
    .loading-overlay.show {
        display: flex;
    }
    
    .loading-spinner {
        background: white;
        padding: 30px;
        border-radius: 10px;
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: 15px;
    }
    
    .spinner {
        border: 4px solid #f3f3f3;
        border-top: 4px solid var(--primary);
        border-radius: 50%;
        width: 40px;
        height: 40px;
        animation: spin 1s linear infinite;
    }
    
    @keyframes spin {
        0% { transform: rotate(0deg); }
        100% { transform: rotate(360deg); }
    }
    
    .form-row {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 20px;
    }
    
    @media (max-width: 768px) {
        .form-row {
            grid-template-columns: 1fr;
        }
    }
</style>

<div class="sidebar">
    <div class="sidebar-icon active" title="Products">
        <i class="fas fa-box"></i>
    </div>
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/inventory'" title="Inventory">
        <i class="fas fa-chart-line"></i>
    </div>
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/profile'" title="Profile">
        <i class="fas fa-user-cog"></i>
    </div>
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/home'" title="Dashboard" style="margin-top: auto;">
        <i class="fas fa-home"></i>
    </div>
</div>

<div class="main-container">
    <div class="top-bar">
        <div class="page-title-section">
            <h1>Edit Product</h1>
            <div class="breadcrumb">
                <a href="/inventory-management/supplier/products">Products</a>
                <span>/</span>
                <span>Edit Product #${productId}</span>
            </div>
        </div>
        <div class="top-bar-actions">
            <div style="display: flex; align-items: center; gap: 10px;">
                <span style="font-weight: 600;">Supplier</span>
            </div>
        </div>
    </div>
    
    <div class="content-area">
        <div class="alert alert-success" id="success-alert">
            <i class="fas fa-check-circle"></i>
            <span id="success-message"></span>
        </div>
        
        <div class="alert alert-error" id="error-alert">
            <i class="fas fa-exclamation-circle"></i>
            <span id="error-message"></span>
        </div>
        
        <div class="alert alert-info" id="info-alert">
            <i class="fas fa-info-circle"></i>
            <span>Loading product details...</span>
        </div>
        
        <div class="form-card" id="product-form-card" style="display: none;">
            <div class="form-header">
                <h2>Product Information</h2>
            </div>
            
            <form id="edit-product-form">
                <input type="hidden" id="product-id" value="${productId}">
                
                <div class="form-group">
                    <label class="form-label" for="product-name">
                        Product Name <span class="required">*</span>
                    </label>
                    <input 
                        type="text" 
                        id="product-name" 
                        class="form-input" 
                        placeholder="Enter product name"
                        required
                    >
                    <div class="error-message" id="name-error"></div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label" for="product-sku">
                            SKU <span class="required">*</span>
                        </label>
                        <input 
                            type="text" 
                            id="product-sku" 
                            class="form-input" 
                            placeholder="e.g., PROD-001"
                            required
                        >
                        <div class="error-message" id="sku-error"></div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="product-price">
                            Price ($) <span class="required">*</span>
                        </label>
                        <input 
                            type="number" 
                            id="product-price" 
                            class="form-input" 
                            placeholder="0.00"
                            step="0.01"
                            min="0"
                            required
                        >
                        <div class="error-message" id="price-error"></div>
                    </div>
                </div>
                
                <div class="form-group">
                    <label class="form-label" for="product-stock">
                        Current Stock <span class="required">*</span>
                    </label>
                    <input 
                        type="number" 
                        id="product-stock" 
                        class="form-input" 
                        placeholder="0"
                        min="0"
                        required
                    >
                    <div class="error-message" id="stock-error"></div>
                </div>
                
                <div class="form-group">
                    <label class="form-label" for="product-description">
                        Description
                    </label>
                    <textarea 
                        id="product-description" 
                        class="form-textarea" 
                        placeholder="Enter product description (optional)"
                    ></textarea>
                </div>
                
                <div class="form-actions">
                    <a href="/inventory-management/supplier/products" class="btn btn-secondary">
                        <i class="fas fa-times"></i> Cancel
                    </a>
                    <button type="submit" class="btn btn-primary" id="submit-btn">
                        <i class="fas fa-save"></i> Update Product
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="loading-overlay" id="loading-overlay">
    <div class="loading-spinner">
        <div class="spinner"></div>
        <span>Updating product...</span>
    </div>
</div>

<script>
var productId = ${productId};

$(document).ready(function() {
    loadProductDetails();
    
    $('#edit-product-form').on('submit', function(e) {
        e.preventDefault();
        updateProduct();
    });
});

function loadProductDetails() {
    const jwtToken = localStorage.getItem('jwtToken');
    
    if (!jwtToken) {
        showError('Authentication required. Please login.');
        setTimeout(() => {
            window.location.href = '/inventory-management/login';
        }, 2000);
        return;
    }
    
    $('#info-alert').addClass('show');
    
    $.ajax({
        url: '/inventory-management/api/supplier/products',
        type: 'GET',
        headers: {
            'Authorization': 'Bearer ' + jwtToken
        },
        success: function(products) {
            $('#info-alert').removeClass('show');
            
            var product = products.find(p => p.id === productId);
            
            if (!product) {
                showError('Product not found');
                setTimeout(() => {
                    window.location.href = '/inventory-management/supplier/products';
                }, 2000);
                return;
            }
            
            populateForm(product);
            $('#product-form-card').show();
        },
        error: function(xhr) {
            $('#info-alert').removeClass('show');
            var errorMsg = 'Error loading product details';
            if (xhr.responseJSON && xhr.responseJSON.message) {
                errorMsg = xhr.responseJSON.message;
            }
            showError(errorMsg);
        }
    });
}

function populateForm(product) {
    $('#product-name').val(product.name);
    $('#product-sku').val(product.sku);
    $('#product-price').val(product.price);
    $('#product-stock').val(product.currentStock);
    $('#product-description').val(product.description || '');
}

function updateProduct() {
    // Clear previous errors
    $('.form-input').removeClass('error');
    $('.error-message').removeClass('show');
    
    // Validate form
    var isValid = true;
    
    var name = $('#product-name').val().trim();
    if (!name) {
        showFieldError('name', 'Product name is required');
        isValid = false;
    }
    
    var sku = $('#product-sku').val().trim();
    if (!sku) {
        showFieldError('sku', 'SKU is required');
        isValid = false;
    }
    
    var price = parseFloat($('#product-price').val());
    if (isNaN(price) || price < 0) {
        showFieldError('price', 'Valid price is required');
        isValid = false;
    }
    
    var stock = parseInt($('#product-stock').val());
    if (isNaN(stock) || stock < 0) {
        showFieldError('stock', 'Valid stock quantity is required');
        isValid = false;
    }
    
    if (!isValid) {
        return;
    }
    
    var productData = {
        name: name,
        sku: sku,
        price: price,
        currentStock: stock,
        description: $('#product-description').val().trim()
    };
    
    const jwtToken = localStorage.getItem('jwtToken');
    
    $('#loading-overlay').addClass('show');
    $('#submit-btn').prop('disabled', true);
    
    $.ajax({
        url: '/inventory-management/api/supplier/products/new/' + productId,
        type: 'PUT',
        headers: {
            'Authorization': 'Bearer ' + jwtToken,
            'Content-Type': 'application/json'
        },
        data: JSON.stringify(productData),
        success: function(response) {
            $('#loading-overlay').removeClass('show');
            $('#submit-btn').prop('disabled', false);
            
            showSuccess('Product updated successfully!');
            
            setTimeout(() => {
                window.location.href = '/inventory-management/supplier/products';
            }, 1500);
        },
        error: function(xhr) {
            $('#loading-overlay').removeClass('show');
            $('#submit-btn').prop('disabled', false);
            
            var errorMsg = 'Error updating product';
            if (xhr.responseJSON && xhr.responseJSON.message) {
                errorMsg = xhr.responseJSON.message;
            }
            showError(errorMsg);
        }
    });
}

function showFieldError(field, message) {
    $('#product-' + field).addClass('error');
    $('#' + field + '-error').text(message).addClass('show');
}

function showSuccess(message) {
    $('#success-message').text(message);
    $('#success-alert').addClass('show');
    $('#error-alert').removeClass('show');
    
    setTimeout(() => {
        $('#success-alert').removeClass('show');
    }, 5000);
}

function showError(message) {
    $('#error-message').text(message);
    $('#error-alert').addClass('show');
    $('#success-alert').removeClass('show');
    
    setTimeout(() => {
        $('#error-alert').removeClass('show');
    }, 5000);
}
</script>

<%@ include file="/WEB-INF/views/fragments/footer.jsp" %>