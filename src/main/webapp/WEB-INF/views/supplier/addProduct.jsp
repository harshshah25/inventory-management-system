<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

<style>
    :root {
        --primary: #4A90E2;
        --light-bg: #F8FAFB;
        --dark-text: #2C3E50;
        --border: #E1E8ED;
    }

    body {
        background: var(--light-bg);
        font-family: 'Inter', sans-serif;
        margin: 0;
        color: var(--dark-text);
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
        padding: 30px;
    }

    .top-bar {
        background: white;
        padding: 20px 30px;
        border-bottom: 1px solid var(--border);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .form-container {
        margin-top: 30px;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        max-width: 700px;
    }

    .form-group {
        margin-bottom: 20px;
    }

    label {
        display: block;
        font-weight: 600;
        margin-bottom: 5px;
    }

    input, textarea {
        width: 100%;
        padding: 12px 15px;
        border-radius: 8px;
        border: 1px solid var(--border);
        font-size: 1rem;
        box-sizing: border-box;
    }

    textarea {
        resize: vertical;
    }

    .btn-primary {
        background: var(--primary);
        color: white;
        padding: 12px 25px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-size: 1rem;
        transition: background 0.2s;
    }

    .btn-primary:hover {
        background: #3a78c2;
    }

    .btn-secondary {
        background: #E1E8ED;
        color: var(--dark-text);
        padding: 12px 25px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-size: 1rem;
        margin-left: 10px;
    }

    .form-actions {
        margin-top: 25px;
    }

    .error-msg {
        color: red;
        margin-bottom: 10px;
    }

    .success-msg {
        color: green;
        margin-bottom: 10px;
    }
</style>

<div class="sidebar">
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/products'"><i class="fas fa-box"></i></div>
    <div class="sidebar-icon active"><i class="fas fa-plus-circle"></i></div>
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/profile'"><i class="fas fa-user-cog"></i></div>
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/home'" style="margin-top: auto;"><i class="fas fa-home"></i></div>
</div>

<div class="main-container">
    <div class="top-bar">
        <h1 id="formTitle">Add New Product</h1>
    </div>

    <div class="form-container">
        <div id="message"></div>
        <form id="addProductForm">

            <!-- Hidden field for Product ID (used for update) -->
            <input type="hidden" id="productId" name="id">

            <div class="form-group">
                <label for="productName">Product Name <span style="color:red;"></span></label>
                <input type="text" id="productName" name="name" required>
            </div>

            <div class="form-group">
                <label for="sku">SKU <span style="color:red;"></span></label>
                <input type="text" id="sku" name="sku" required>
            </div>

            <div class="form-group">
                <label for="price">Price</label>
                <input type="number" id="price" name="price" step="0.01" min="0" required>
            </div>

            <div class="form-group">
                <label for="currentStock">Current Stock</label>
                <input type="number" id="currentStock" name="currentStock" step="1" min="0">
            </div>

            <div class="form-group">
                <label for="description">Description</label>
                <textarea id="description" name="description" rows="4"></textarea>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn-primary">Save Product</button>
                <button type="button" class="btn-secondary" onclick="window.location.href='/inventory-management/supplier/products'">Back to My Products</button>
            </div>
        </form>
    </div>
</div>

<script>
$(document).ready(function() {
    $('#addProductForm').submit(function(e) {
        e.preventDefault();

        const productId = $('#productId').val(); // Get ID (if updating)
        const productData = {
            id: productId || null,
            name: $('#productName').val(),
            sku: $('#sku').val(),
            price: parseFloat($('#price').val()) || 0.0,
            description: $('#description').val(),
            currentStock: parseInt($('#currentStock').val()) || 0
        };

        let url = '/inventory-management/api/supplier/products/new';
        let method = 'POST';

        // If ID exists, use PUT for update
        if(productId) {
            url += '/' + productId;
            method = 'PUT';
        }

        $.ajax({
            url: url,
            method: method,
            contentType: 'application/json',
            data: JSON.stringify(productData),
            success: function(response) {
                $('#message').html('<div class="success-msg">Product saved successfully!</div>');
                setTimeout(function() {
                    window.location.href = '/inventory-management/supplier/products/new';
                }, 1200);
            },
            error: function(xhr) {
                let errMsg = 'Error saving product';
                if(xhr.responseJSON && xhr.responseJSON.message) {
                    errMsg = xhr.responseJSON.message;
                }
                $('#message').html('<div class="error-msg">' + errMsg + '</div>');
            }
        });
    });

    // Optional: If editing, populate fields from product object
    // Example usage: populateForm(product);
    function populateForm(product) {
        $('#productId').val(product.id);
        $('#productName').val(product.name);
        $('#sku').val(product.sku);
        $('#price').val(product.price);
        $('#currentStock').val(product.currentStock);
        $('#description').val(product.description);
        $('#formTitle').text('Edit Product');
    }
});

</script>
