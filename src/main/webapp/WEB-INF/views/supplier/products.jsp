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
    
    .top-bar-actions {
        display: flex;
        gap: 15px;
        align-items: center;
    }
    
    .content-area {
        padding: 30px;
    }
    
    .filter-bar {
        background: white;
        padding: 20px;
        border-radius: 10px;
        margin-bottom: 20px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    
    .search-group {
        display: flex;
        gap: 10px;
        align-items: center;
    }
    
    .search-input {
        padding: 10px 15px;
        border: 1px solid var(--border);
        border-radius: 8px;
        width: 300px;
        font-size: 0.9rem;
    }
    
    .search-input:focus {
        outline: none;
        border-color: var(--primary);
    }
    
    .filter-select {
        padding: 10px 15px;
        border: 1px solid var(--border);
        border-radius: 8px;
        background: white;
        cursor: pointer;
    }
    
    .btn-new-stock {
        background: var(--primary);
        color: white;
        padding: 10px 20px;
        border: none;
        border-radius: 8px;
        font-weight: 600;
        cursor: pointer;
        display: flex;
        align-items: center;
        gap: 8px;
        text-decoration: none;
    }
    
    .btn-new-stock:hover {
        background: #357ABD;
    }
    
    .products-table-card {
        background: white;
        border-radius: 10px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        overflow: hidden;
    }
    
    .table-wrapper {
        overflow-x: auto;
    }
    
    table {
        width: 100%;
        border-collapse: collapse;
    }
    
    .table-header-row {
        background: var(--light-bg);
    }
    
    .table-header-row th {
        padding: 15px;
        text-align: left;
        font-size: 0.75rem;
        font-weight: 600;
        color: #7F8C8D;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        border-bottom: 2px solid var(--border);
    }
    
    .table-header-row th:first-child {
        padding-left: 30px;
    }
    
    tbody tr {
        border-bottom: 1px solid #F0F3F5;
        transition: background 0.2s;
    }
    
    tbody tr:hover {
        background: #F8FAFB;
    }
    
    tbody td {
        padding: 18px 15px;
        font-size: 0.9rem;
    }
    
    tbody td:first-child {
        padding-left: 30px;
    }
    
    .checkbox {
        width: 18px;
        height: 18px;
        cursor: pointer;
    }
    
    .product-id {
        font-weight: 600;
        color: var(--primary);
    }
    
    .status-badge {
        padding: 6px 12px;
        border-radius: 20px;
        font-size: 0.75rem;
        font-weight: 600;
        display: inline-block;
    }
    
    .status-completed {
        background: #E8F5E9;
        color: #2E7D32;
    }
    
    .status-pending {
        background: #FFF3E0;
        color: #F57C00;
    }
    
    .status-out {
        background: #FFEBEE;
        color: #C62828;
    }
    
    .action-btns {
        display: flex;
        gap: 8px;
    }
    
    .btn-action {
        padding: 6px 12px;
        border-radius: 6px;
        font-size: 0.8rem;
        font-weight: 600;
        cursor: pointer;
        border: none;
        display: inline-flex;
        align-items: center;
        gap: 5px;
        text-decoration: none;
    }
    
    .btn-edit {
        background: #E3F2FD;
        color: #1976D2;
    }
    
    .btn-view {
        background: #F3E5F5;
        color: #7B1FA2;
    }
    
    .empty-state {
        text-align: center;
        padding: 60px 20px;
        color: #7F8C8D;
    }
    
    .empty-state i {
        font-size: 4rem;
        margin-bottom: 20px;
        opacity: 0.3;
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
            <h1>My Products</h1>
        </div>
        <div class="top-bar-actions">
            <i class="fas fa-search" style="color: #7F8C8D; cursor: pointer;"></i>
            <i class="fas fa-bell" style="color: #7F8C8D; cursor: pointer;"></i>
            <div style="display: flex; align-items: center; gap: 10px;">
                <div style="width: 35px; height: 35px; border-radius: 50%; background: var(--primary); color: white; display: flex; align-items: center; justify-content: center; font-weight: 600;">
                    S
                </div>
                <span style="font-weight: 600;">Supplier</span>
            </div>
        </div>
    </div>
    
    <div class="content-area">
        <div class="filter-bar">
            <div class="search-group">
                <i class="fas fa-search" style="color: #7F8C8D;"></i>
                <input type="text" class="search-input" id="quick-search" placeholder="Quick search...">
                <select class="filter-select" id="status-filter">
                    <option value="">Status</option>
                    <option value="in-stock">In Stock</option>
                    <option value="low-stock">Low Stock</option>
                    <option value="out-stock">Out of Stock</option>
                </select>
            </div>
            <a href="/inventory-management/supplier/products/new" class="btn-new-stock">
                <i class="fas fa-plus"></i> New Product
            </a>
        </div>
        
        <div class="products-table-card">
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr class="table-header-row">
                            <th><input type="checkbox" class="checkbox" id="select-all"></th>
                            <th>Product ID</th>
                            <th>Product Name</th>
                            <th>SKU</th>
                            <th>Price</th>
                            <th>Current Stock</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody id="products-tbody">
                        <tr>
                            <td colspan="8">
                                <div class="empty-state">
                                    <i class="fas fa-spinner fa-spin"></i>
                                    <p>Loading products...</p>
                                </div>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script>
var allProducts = [];

$(document).ready(function() {
    loadProducts();
    
    $('#quick-search').on('keyup', function() {
        filterProducts();
    });
    
    $('#status-filter').on('change', function() {
        filterProducts();
    });
    
    $('#select-all').on('change', function() {
        $('.product-checkbox').prop('checked', $(this).is(':checked'));
    });
});

function loadProducts() {
    $.ajax({
        url: '/inventory-management/api/supplier/products',
        type: 'GET',
        success: function(products) {
            allProducts = products;
            renderProducts(products);
        },
        error: function(xhr) {
            $('#products-tbody').html('<tr><td colspan="8"><div class="empty-state"><i class="fas fa-exclamation-triangle"></i><p>Error loading products</p></div></td></tr>');
        }
    });
}

function renderProducts(products) {
    var tbody = $('#products-tbody');
    tbody.empty();
    
    if (products.length === 0) {
        tbody.html('<tr><td colspan="8"><div class="empty-state"><i class="fas fa-box-open"></i><p>No products found. Click "New Product" to add your first product.</p></div></td></tr>');
        return;
    }
    
    products.forEach(function(p) {
        var statusClass, statusText;
        if (p.currentStock === 0) {
            statusClass = 'status-out';
            statusText = 'Out of Stock';
        } else if (p.currentStock <= 10) {
            statusClass = 'status-pending';
            statusText = 'Low Stock';
        } else {
            statusClass = 'status-completed';
            statusText = 'In Stock';
        }
        
        var row = '<tr>' +
            '<td><input type="checkbox" class="checkbox product-checkbox"></td>' +
            '<td><span class="product-id">#' + p.id + '</span></td>' +
            '<td>' + escapeHtml(p.name) + '</td>' +
            '<td>' + escapeHtml(p.sku) + '</td>' +
            '<td>$' + p.price.toFixed(2) + '</td>' +
            '<td><strong>' + p.currentStock + '</strong></td>' +
            '<td><span class="status-badge ' + statusClass + '">' + statusText + '</span></td>' +
            '<td><div class="action-btns">' +
            '<a href="/inventory-management/supplier/products/' + p.id + '/edit" class="btn-action btn-edit"><i class="fas fa-edit"></i> Edit</a>' +
            '<a href="/inventory-management/supplier/inventory?productId=' + p.id + '" class="btn-action btn-view"><i class="fas fa-chart-bar"></i> View</a>' +
            '</div></td>' +
            '</tr>';
        tbody.append(row);
    });
}

function filterProducts() {
    var searchTerm = $('#quick-search').val().toLowerCase();
    var status = $('#status-filter').val();
    
    var filtered = allProducts.filter(function(p) {
        var matchSearch = !searchTerm || 
            p.name.toLowerCase().includes(searchTerm) || 
            p.sku.toLowerCase().includes(searchTerm) ||
            p.id.toString().includes(searchTerm);
        
        var matchStatus = !status || 
            (status === 'in-stock' && p.currentStock > 10) ||
            (status === 'low-stock' && p.currentStock > 0 && p.currentStock <= 10) ||
            (status === 'out-stock' && p.currentStock === 0);
        
        return matchSearch && matchStatus;
    });
    
    renderProducts(filtered);
}

function escapeHtml(text) {
    if (!text) return '';
    var div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}
</script>

<%@ include file="/WEB-INF/views/fragments/footer.jsp" %>