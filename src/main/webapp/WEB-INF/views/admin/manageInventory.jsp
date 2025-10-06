<%--
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Adjust Inventory</title>
</head>
<body>
<h1>Adjust Inventory Page</h1>

<form action="${pageContext.request.contextPath}/api/admin/inventory/adjust" method="post">
    <label>Product ID:</label>
    <input type="text" name="productId" required /><br><br>

    <label>Quantity Change:</label>
    <input type="number" name="quantity" required /><br><br>

    <label>Adjustment Type:</label>
    <select name="type">
        <option value="add">Add</option>
        <option value="subtract">Subtract</option>
    </select><br><br>

    <button type="submit">Submit Adjustment</button>
</form>

</body>
</html>
--%>



<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/views/common/header.jsp" %>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

<style>
    :root {
        --primary: #4e73df;
        --success: #1cc88a;
        --warning: #f6c23e;
        --danger: #e74a3b;
        --info: #36b9cc;
        --light-bg: #f8f9fc;
    }
    
    body {
        background: var(--light-bg);
        font-family: 'Segoe UI', Tahoma, sans-serif;
    }
    
    .container-fluid {
        padding: 30px;
        max-width: 1400px;
        margin: 0 auto;
    }
    
    .page-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 30px;
        padding-bottom: 15px;
        border-bottom: 2px solid #e3e6f0;
    }
    
    .page-header h2 {
        color: #5a5c69;
        font-weight: 400;
        margin: 0;
    }
    
    .btn-back {
        background: #858796;
        color: white;
        padding: 10px 20px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        text-decoration: none;
        display: inline-block;
    }
    
    .btn-back:hover {
        background: #6e707e;
        color: white;
    }
    
    .content-wrapper {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 25px;
        margin-bottom: 25px;
    }
    
    .card {
        background: white;
        border-radius: 10px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        overflow: hidden;
    }
    
    .card-header {
        background: linear-gradient(135deg, var(--primary) 0%, #224abe 100%);
        color: white;
        padding: 20px;
        font-size: 1.1rem;
        font-weight: 600;
        display: flex;
        align-items: center;
        gap: 10px;
    }
    
    .card-header.success {
        background: linear-gradient(135deg, var(--success) 0%, #13855c 100%);
    }
    
    .card-header.info {
        background: linear-gradient(135deg, var(--info) 0%, #2a8ea5 100%);
    }
    
    .card-body {
        padding: 25px;
    }
    
    .form-group {
        margin-bottom: 20px;
    }
    
    .form-group label {
        display: block;
        font-weight: 600;
        margin-bottom: 8px;
        color: #5a5c69;
        font-size: 0.9rem;
    }
    
    .form-group label span {
        color: var(--danger);
    }
    
    .form-control {
        width: 100%;
        padding: 12px;
        border: 2px solid #d1d3e2;
        border-radius: 6px;
        font-size: 0.95rem;
        transition: border-color 0.3s;
    }
    
    .form-control:focus {
        outline: none;
        border-color: var(--primary);
        box-shadow: 0 0 0 3px rgba(78, 115, 223, 0.1);
    }
    
    .btn {
        padding: 12px 25px;
        border: none;
        border-radius: 6px;
        font-size: 0.95rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s;
        display: inline-flex;
        align-items: center;
        gap: 8px;
    }
    
    .btn-primary {
        background: var(--primary);
        color: white;
    }
    
    .btn-primary:hover {
        background: #2e59d9;
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(78, 115, 223, 0.4);
    }
    
    .btn-success {
        background: var(--success);
        color: white;
    }
    
    .btn-success:hover {
        background: #17a673;
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(28, 200, 138, 0.4);
    }
    
    .btn-secondary {
        background: #858796;
        color: white;
    }
    
    .btn-full {
        width: 100%;
        justify-content: center;
    }
    
    .alert {
        padding: 15px 20px;
        border-radius: 6px;
        margin-bottom: 20px;
        display: flex;
        align-items: center;
        gap: 10px;
        font-size: 0.9rem;
    }
    
    .alert-success {
        background: #d4edda;
        border: 1px solid #c3e6cb;
        color: #155724;
    }
    
    .alert-danger {
        background: #f8d7da;
        border: 1px solid #f5c6cb;
        color: #721c24;
    }
    
    .alert-info {
        background: #d1ecf1;
        border: 1px solid #bee5eb;
        color: #0c5460;
    }
    
    .product-selector {
        display: grid;
        grid-template-columns: 1fr auto;
        gap: 10px;
        align-items: end;
    }
    
    .table-container {
        max-height: 500px;
        overflow-y: auto;
        border: 1px solid #e3e6f0;
        border-radius: 8px;
    }
    
    table {
        width: 100%;
        border-collapse: collapse;
    }
    
    thead th {
        position: sticky;
        top: 0;
        background: #f8f9fc;
        padding: 15px;
        text-align: left;
        font-weight: 600;
        color: #858796;
        text-transform: uppercase;
        font-size: 0.75rem;
        border-bottom: 2px solid #e3e6f0;
        z-index: 10;
    }
    
    tbody td {
        padding: 15px;
        border-bottom: 1px solid #e3e6f0;
        color: #5a5c69;
    }
    
    tbody tr:hover {
        background: #f8f9fc;
    }
    
    .badge {
        padding: 5px 12px;
        border-radius: 20px;
        font-size: 0.75rem;
        font-weight: 600;
        display: inline-block;
    }
    
    .badge-add {
        background: #d4edda;
        color: #155724;
    }
    
    .badge-remove {
        background: #f8d7da;
        color: #721c24;
    }
    
    .badge-adjust {
        background: #d1ecf1;
        color: #0c5460;
    }
    
    .change-type-selector {
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: 10px;
        margin-bottom: 20px;
    }
    
    .type-option {
        padding: 15px;
        border: 2px solid #e3e6f0;
        border-radius: 8px;
        text-align: center;
        cursor: pointer;
        transition: all 0.3s;
    }
    
    .type-option:hover {
        border-color: var(--primary);
        background: #f8f9fc;
    }
    
    .type-option.selected {
        border-color: var(--primary);
        background: var(--primary);
        color: white;
    }
    
    .type-option i {
        font-size: 2rem;
        display: block;
        margin-bottom: 8px;
    }
    
    .full-width-card {
        grid-column: 1 / -1;
    }
    
    @media (max-width: 968px) {
        .content-wrapper {
            grid-template-columns: 1fr;
        }
    }
</style>

<div class="container-fluid">
    <div class="page-header">
        <h2><i class="fas fa-boxes"></i> Manage Inventory Levels</h2>
        <a href="/inventory-management/admin/home" class="btn-back">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
    </div>

    <div class="content-wrapper">
        <!-- Adjust Stock Form -->
        <div class="card">
            <div class="card-header">
                <i class="fas fa-edit"></i> Manage Stock
            </div>
            <div class="card-body">
                <div id="adjust-message"></div>
                
                <form id="adjust-form">
                    <div class="form-group">
                        <label>Select Product <span>*</span></label>
                        <div class="product-selector">
                            <select id="product-select" class="form-control" required>
                                <option value="">-- Select a Product --</option>
                            </select>
                            <button type="button" class="btn btn-secondary" onclick="refreshProducts()">
                                <i class="fas fa-sync-alt"></i>
                            </button>
                        </div>
                    </div>
                    
                    <div id="current-stock-display" style="display: none; padding: 15px; background: #f8f9fc; border-radius: 6px; margin-bottom: 20px;">
                        <strong>Current Stock:</strong> <span id="current-stock-value">0</span>
                    </div>
                    
                    <div class="form-group">
                        <label>Change Type <span>*</span></label>
                        <div class="change-type-selector">
                            <div class="type-option" data-type="ADD">
                                <i class="fas fa-plus-circle"></i>
                                <div>Add Stock</div>
                            </div>
                            <div class="type-option" data-type="REMOVE">
                                <i class="fas fa-minus-circle"></i>
                                <div>Remove Stock</div>
                            </div>
                        </div>
                        <input type="hidden" id="change-type" required>
                    </div>
                    
                    <div class="form-group">
                        <label>Quantity <span>*</span></label>
                        <input type="number" id="quantity" class="form-control" 
                               placeholder="Enter quantity" min="0" required>
                    </div>
                    
                    <div class="form-group">
                        <label>Note (Optional)</label>
                        <textarea id="note" class="form-control" rows="3" 
                                  placeholder="Add a note about this adjustment..."></textarea>
                    </div>
                    
                    <button type="submit" class="btn btn-primary btn-full">
                        <i class="fas fa-save"></i> Save Adjustment
                    </button>
                </form>
            </div>
        </div>

        <!-- Quick Info -->
        <div class="card">
            <div class="card-header info">
                <i class="fas fa-info-circle"></i> Quick Info
            </div>
            <div class="card-body">  
                <div style="padding: 15px; background: #f8f9fc; border-radius: 6px; margin-top: 15px;">
                    <h6 style="margin: 0 0 10px 0; color: #5a5c69;">Stock Statistics</h6>
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 10px;">
                        <div>
                            <small style="color: #858796;">Total Products</small>
                            <div style="font-size: 1.5rem; font-weight: bold; color: var(--primary);" id="stat-total">0</div>
                        </div>
                        <div>
                            <small style="color: #858796;">Low Stock</small>
                            <div style="font-size: 1.5rem; font-weight: bold; color: var(--warning);" id="stat-low">0</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Recent Adjustments -->
    <div class="card full-width-card">
        <div class="card-header success">
            <i class="fas fa-history"></i> Recent Adjustments
            <div style="margin-left: auto;">
                <button class="btn btn-secondary" style="padding: 6px 12px;" onclick="loadRecentAdjustments()">
                    <i class="fas fa-sync-alt"></i> Refresh
                </button>
            </div>
        </div>
        <div class="card-body">
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>Date & Time</th>
                            <th>Product</th>
                            <th>Type</th>
                            <th>Quantity</th>
                            <th>Result Stock</th>
                            <th>Changed By</th>
                            <th>Note</th>
                        </tr>
                    </thead>
                    <tbody id="adjustments-table">
                        <tr>
                            <td colspan="7" style="text-align: center; padding: 40px;">
                                <i class="fas fa-spinner fa-spin" style="font-size: 2rem; color: #858796;"></i>
                                <div style="margin-top: 10px; color: #858796;">Loading adjustments...</div>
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
var selectedProductId = null;

$(document).ready(function() {
    loadProducts();
    loadRecentAdjustments();
    
    // Change type selector
    $('.type-option').click(function() {
        $('.type-option').removeClass('selected');
        $(this).addClass('selected');
        $('#change-type').val($(this).data('type'));
    });
    
    // Product selection
    $('#product-select').change(function() {
        var productId = $(this).val();
        if (productId) {
            selectedProductId = productId;
            var product = allProducts.find(function(p) { return p.id == productId; });
            if (product) {
                $('#current-stock-value').text(product.currentStock);
                $('#current-stock-display').slideDown();
            }
        } else {
            $('#current-stock-display').slideUp();
        }
    });
    
    // Form submission
    $('#adjust-form').submit(function(e) {
        e.preventDefault();
        adjustInventory();
    });
});

function loadProducts() {
    $.ajax({
        url: '/inventory-management/api/products?limit=1000',
        type: 'GET',
        success: function(products) {
            allProducts = products;
            renderProductDropdown(products);
            updateStats(products);
        },
        error: function() {
            showMessage('Error loading products', 'danger');
        }
    });
}

function renderProductDropdown(products) {
    var select = $('#product-select');
    select.html('<option value="">-- Select a Product --</option>');
    
    products.forEach(function(p) {
        var stockInfo = ' (Stock: ' + p.currentStock + ')';
        select.append('<option value="' + p.id + '">' + 
                     escapeHtml(p.name) + ' - ' + escapeHtml(p.sku) + stockInfo + 
                     '</option>');
    });
}

function updateStats(products) {
    var total = products.length;
    var low = products.filter(function(p) { return p.currentStock <= 10; }).length;
    $('#stat-total').text(total);
    $('#stat-low').text(low);
}

function refreshProducts() {
    loadProducts();
    showMessage('Products refreshed!', 'success');
}

function adjustInventory() {
    var productId = $('#product-select').val();
    var changeType = $('#change-type').val();
    var quantity = $('#quantity').val();
    var note = $('#note').val();
    
    if (!productId) {
        showMessage('Please select a product', 'danger');
        return;
    }
    
    if (!changeType) {
        showMessage('Please select a change type', 'danger');
        return;
    }
    
    if (!quantity || quantity < 0) {
        showMessage('Please enter a valid quantity', 'danger');
        return;
    }
    
    var data = {
        productId: parseInt(productId),
        changeType: changeType,
        quantity: parseInt(quantity),
        note: note
    };
    
    $.ajax({
        url: '/inventory-management/api/admin/inventory/manageInventory',
        type: 'POST',
        contentType: 'application/json',
        data: JSON.stringify(data),
        success: function(result) {
            showMessage('Stock adjusted successfully! New stock: ' + result.resultingStock, 'success');
            
            // Reset form
            $('#adjust-form')[0].reset();
            $('.type-option').removeClass('selected');
            $('#current-stock-display').slideUp();
            
            // Reload data
            loadProducts();
            loadRecentAdjustments();
        },
        error: function(xhr) {
            var errorMsg = 'Error adjusting inventory';
            if (xhr.responseJSON && xhr.responseJSON.message) {
                errorMsg = xhr.responseJSON.message;
            }
            showMessage(errorMsg, 'danger');
        }
    });
}

function loadRecentAdjustments() {
    // Get recent adjustments from all products
    if (allProducts.length === 0) {
        setTimeout(loadRecentAdjustments, 1000);
        return;
    }
    
    var adjustments = [];
    var promises = [];
    
    // Fetch history for first 10 products
    allProducts.slice(0, 10).forEach(function(product) {
        var promise = $.ajax({
            url: '/inventory-management/api/admin/inventory/' + product.id + '/history',
            type: 'GET'
        }).then(function(records) {
            records.forEach(function(record) {
                record.productName = product.name;
                adjustments.push(record);
            });
        });
        promises.push(promise);
    });
    
    $.when.apply($, promises).done(function() {
        // Sort by date
        adjustments.sort(function(a, b) {
            return new Date(b.createdAt) - new Date(a.createdAt);
        });
        
        renderAdjustmentsTable(adjustments.slice(0, 20));
    }).fail(function() {
        $('#adjustments-table').html('<tr><td colspan="7" style="text-align: center; color: var(--danger);">Error loading adjustments</td></tr>');
    });
}

function renderAdjustmentsTable(adjustments) {
    var tbody = $('#adjustments-table');
    tbody.empty();
    
    if (adjustments.length === 0) {
        tbody.html('<tr><td colspan="7" style="text-align: center; padding: 40px; color: #858796;">No adjustments found</td></tr>');
        return;
    }
    
    adjustments.forEach(function(adj) {
        var date = new Date(adj.createdAt).toLocaleString();
        var badgeClass = adj.changeType === 'ADD' ? 'badge-add' : 
                        (adj.changeType === 'REMOVE' ? 'badge-remove' : 'badge-adjust');
        var changedBy = (adj.changedBy && adj.changedBy.username) ? adj.changedBy.username : 'System';
        var noteText = adj.note ? escapeHtml(adj.note) : '-';
        
        var row = '<tr>' +
                  '<td>' + date + '</td>' +
                  '<td>' + escapeHtml(adj.productName) + '</td>' +
                  '<td><span class="badge ' + badgeClass + '">' + adj.changeType + '</span></td>' +
                  '<td>' + adj.quantity + '</td>' +
                  '<td><strong>' + adj.resultingStock + '</strong></td>' +
                  '<td>' + escapeHtml(changedBy) + '</td>' +
                  '<td>' + noteText + '</td>' +
                  '</tr>';
        tbody.append(row);
    });
}

function showMessage(message, type) {
    var alertClass = 'alert-' + type;
    var icon = type === 'success' ? 'fa-check-circle' : 'fa-exclamation-circle';
    
    var html = '<div class="alert ' + alertClass + '">' +
               '<i class="fas ' + icon + '"></i>' +
               '<div>' + message + '</div>' +
               '</div>';
    
    $('#adjust-message').html(html);
    
    setTimeout(function() {
        $('#adjust-message').fadeOut(function() {
            $(this).empty().show();
        });
    }, 5000);
}

function escapeHtml(text) {
    if (!text) return '';
    var div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}
</script>

<%@ include file="/WEB-INF/views/fragments/footer.jsp" %>