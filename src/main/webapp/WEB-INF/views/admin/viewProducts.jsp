<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<style>
:root {
	--primary: #4e73df;
	--success: #1cc88a;
	--warning: #f6c23e;
	--danger: #e74a3b;
	--info: #36b9cc;
	--dark: #5a5c69;
	--light-bg: #f8f9fc;
	--border-color: #e3e6f0;
}

body {
	background: var(--light-bg);
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.container-fluid {
	padding: 20px 30px;
	max-width: 1400px;
	margin: 0 auto;
}

.page-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 25px;
	padding-bottom: 15px;
	border-bottom: 2px solid var(--border-color);
}

.page-header h1 {
	margin: 0;
	font-size: 1.75rem;
	color: var(--dark);
	font-weight: 600;
}

.breadcrumb {
	display: flex;
	gap: 8px;
	font-size: 0.875rem;
	color: #858796;
	margin-top: 5px;
}

.breadcrumb a {
	color: var(--primary);
	text-decoration: none;
}

.breadcrumb a:hover {
	text-decoration: underline;
}

.header-actions {
	display: flex;
	gap: 10px;
}

.btn {
	padding: 10px 20px;
	border: none;
	border-radius: 5px;
	font-size: 0.875rem;
	font-weight: 500;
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
	transform: translateY(-1px);
	box-shadow: 0 4px 8px rgba(78, 115, 223, 0.3);
}

.btn-success {
	background: var(--success);
	color: white;
}

.btn-success:hover {
	background: #17a673;
}

.btn-warning {
	background: var(--warning);
	color: #333;
}

.btn-danger {
	background: var(--danger);
	color: white;
}

.btn-danger:hover {
	background: #c9302c;
}

.btn-info {
	background: var(--info);
	color: white;
}

.btn-sm {
	padding: 6px 12px;
	font-size: 0.75rem;
}

.btn-icon {
	padding: 8px 12px;
}

.card {
	background: white;
	border-radius: 8px;
	box-shadow: 0 2px 4px rgba(0, 0, 0, 0.08);
	margin-bottom: 20px;
}

.card-header {
	padding: 20px;
	border-bottom: 1px solid var(--border-color);
	display: flex;
	justify-content: space-between;
	align-items: center;
	background: linear-gradient(180deg, #ffffff 0%, #f8f9fc 100%);
}

.card-header h5 {
	margin: 0;
	font-size: 1.125rem;
	color: var(--dark);
	font-weight: 600;
	display: flex;
	align-items: center;
	gap: 10px;
}

.card-body {
	padding: 20px;
}

.filters-section {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
	gap: 15px;
	margin-bottom: 20px;
}

.form-group {
	margin-bottom: 0;
}

.form-group label {
	display: block;
	font-size: 0.8rem;
	font-weight: 600;
	color: var(--dark);
	margin-bottom: 5px;
	text-transform: uppercase;
	letter-spacing: 0.5px;
}

.form-control {
	width: 100%;
	padding: 10px 12px;
	border: 1px solid var(--border-color);
	border-radius: 5px;
	font-size: 0.875rem;
	transition: border-color 0.3s;
}

.form-control:focus {
	outline: none;
	border-color: var(--primary);
	box-shadow: 0 0 0 3px rgba(78, 115, 223, 0.1);
}

.search-box {
	position: relative;
}

.search-box i {
	position: absolute;
	left: 12px;
	top: 50%;
	transform: translateY(-50%);
	color: #858796;
}

.search-box input {
	padding-left: 40px;
}

.stats-bar {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
	gap: 15px;
	margin-bottom: 20px;
}

.stat-item {
	background: white;
	padding: 15px;
	border-radius: 8px;
	border-left: 4px solid var(--primary);
	box-shadow: 0 2px 4px rgba(0, 0, 0, 0.08);
}

.stat-item.success {
	border-left-color: var(--success);
}

.stat-item.warning {
	border-left-color: var(--warning);
}

.stat-item.danger {
	border-left-color: var(--danger);
}

.stat-label {
	font-size: 0.75rem;
	color: #858796;
	text-transform: uppercase;
	font-weight: 600;
	margin-bottom: 5px;
}

.stat-value {
	font-size: 1.5rem;
	font-weight: 700;
	color: var(--dark);
}

.table-container {
	overflow-x: auto;
}

table {
	width: 100%;
	border-collapse: separate;
	border-spacing: 0;
}

thead th {
	background: #f8f9fc;
	padding: 15px;
	text-align: left;
	font-size: 0.75rem;
	font-weight: 700;
	color: var(--dark);
	text-transform: uppercase;
	letter-spacing: 0.5px;
	border-bottom: 2px solid var(--border-color);
	position: sticky;
	top: 0;
	z-index: 10;
}

tbody tr {
	transition: background-color 0.2s;
}

tbody tr:hover {
	background-color: #f8f9fc;
}

tbody td {
	padding: 15px;
	border-bottom: 1px solid var(--border-color);
	font-size: 0.875rem;
	color: #5a5c69;
}

.product-img-placeholder {
	width: 50px;
	height: 50px;
	background: var(--light-bg);
	border-radius: 5px;
	display: flex;
	align-items: center;
	justify-content: center;
	color: #858796;
	font-size: 1.5rem;
}

.product-info {
	display: flex;
	align-items: center;
	gap: 12px;
}

.product-details h6 {
	margin: 0 0 4px 0;
	font-size: 0.875rem;
	font-weight: 600;
	color: var(--dark);
}

.product-details small {
	color: #858796;
	font-size: 0.75rem;
}

.badge {
	display: inline-block;
	padding: 5px 12px;
	border-radius: 20px;
	font-size: 0.75rem;
	font-weight: 600;
	text-transform: uppercase;
	letter-spacing: 0.5px;
}

.badge-success {
	background: rgba(28, 200, 138, 0.1);
	color: var(--success);
}

.badge-warning {
	background: rgba(246, 194, 62, 0.1);
	color: #d4a017;
}

.badge-danger {
	background: rgba(231, 74, 59, 0.1);
	color: var(--danger);
}

.action-buttons {
	display: flex;
	gap: 8px;
	flex-wrap: wrap;
}

.empty-state {
	text-align: center;
	padding: 60px 20px;
	color: #858796;
}

.empty-state i {
	font-size: 4rem;
	color: var(--border-color);
	margin-bottom: 20px;
}

.empty-state h4 {
	margin-bottom: 10px;
	color: var(--dark);
}

.pagination {
	display: flex;
	justify-content: center;
	gap: 5px;
	margin-top: 20px;
}

.pagination button {
	padding: 8px 12px;
	border: 1px solid var(--border-color);
	background: white;
	color: var(--dark);
	cursor: pointer;
	border-radius: 4px;
	transition: all 0.3s;
}

.pagination button:hover:not(:disabled) {
	background: var(--primary);
	color: white;
	border-color: var(--primary);
}

.pagination button.active {
	background: var(--primary);
	color: white;
	border-color: var(--primary);
}

.pagination button:disabled {
	opacity: 0.5;
	cursor: not-allowed;
}

.modal {
	position: fixed;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	background-color: rgba(0, 0, 0, 0.5);
	display: none;
	justify-content: center;
	align-items: center;
	z-index: 9999;
}

.modal-content {
	background: white;
	padding: 30px;
	border-radius: 8px;
	width: 400px;
	max-width: 90%;
	position: relative;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.modal-content h2 {
	margin-top: 0;
	font-size: 1.5rem;
	color: var(--dark);
}

.modal-content .close {
	position: absolute;
	top: 10px;
	right: 15px;
	font-size: 1.5rem;
	color: #555;
	cursor: pointer;
}

@media ( max-width : 768px) {
	.page-header {
		flex-direction: column;
		align-items: flex-start;
		gap: 15px;
	}
	.header-actions {
		width: 100%;
		flex-wrap: wrap;
	}
	.filters-section {
		grid-template-columns: 1fr;
	}
	.stats-bar {
		grid-template-columns: repeat(2, 1fr);
	}
	table {
		font-size: 0.75rem;
	}
	thead th, tbody td {
		padding: 10px;
	}
	.action-buttons {
		flex-direction: column;
	}
}
</style>

<div class="container-fluid">
    <div class="page-header">
        <div>
            <h1><i class="fas fa-boxes"></i> Product Management</h1>
            <div class="breadcrumb">
                <a href="<c:url value='/admin/home'/>">Dashboard</a>
                <span>/</span>
                <span>Products</span>
            </div>
        </div>
        <div class="header-actions">
            <button class="btn btn-info btn-icon" onclick="exportProducts()">
                <i class="fas fa-file-export"> Export to Excel</i>
            </button>
        </div>
    </div>

    <div class="stats-bar">
        <div class="stat-item">
            <div class="stat-label">Total Products</div>
            <div class="stat-value" id="total-count">0</div>
        </div>
        <div class="stat-item success">
            <div class="stat-label">In Stock</div>
            <div class="stat-value" id="in-stock-count">0</div>
        </div>
        <div class="stat-item warning">
            <div class="stat-label">Low Stock</div>
            <div class="stat-value" id="low-stock-count">0</div>
        </div>
        <div class="stat-item danger">
            <div class="stat-label">Out of Stock</div>
            <div class="stat-value" id="out-stock-count">0</div>
        </div>
    </div>

    <div class="card">
        <div class="card-header">
            <h5><i class="fas fa-table"></i> All Products</h5>
            <span id="showing-count" style="color: #858796; font-size: 0.875rem;">Showing 0 products</span>
        </div>
        <div class="card-body">
            <div class="filters-section">
                <div class="form-group">
                    <label>Search</label>
                    <div class="search-box">
                        <i class="fas fa-search"></i>
                        <input type="text" id="search-input" class="form-control" placeholder="Search by name or SKU...">
                    </div>
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <select id="status-filter" class="form-control">
                        <option value="">All Status</option>
                        <option value="in-stock">In Stock</option>
                        <option value="low-stock">Low Stock</option>
                        <option value="out-of-stock">Out of Stock</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Supplier</label>
                    <select id="supplier-filter" class="form-control">
                        <option value="">All Suppliers</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Sort By</label>
                    <select id="sort-select" class="form-control">
                        <option value="name-asc">Name (A-Z)</option>
                        <option value="name-desc">Name (Z-A)</option>
                        <option value="price-asc">Price (Low to High)</option>
                        <option value="price-desc">Price (High to Low)</option>
                        <option value="stock-asc">Stock (Low to High)</option>
                        <option value="stock-desc">Stock (High to Low)</option>
                    </select>
                </div>
            </div>

            <div class="table-container">
                <table id="products-table">
                    <thead>
                        <tr>
                            <th>Product</th>
                            <th>SKU</th>
                            <th>Supplier</th>
                            <th>Price</th>
                            <th>Stock</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody id="products-tbody">
                        <tr>
                            <td colspan="7" style="text-align: center; padding: 40px;">
                                <i class="fas fa-spinner fa-spin" style="font-size: 2rem; color: var(--primary);"></i>
                                <p style="margin-top: 10px; color: #858796;">Loading products...</p>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <div class="pagination" id="pagination"></div>
        </div>
    </div>
</div>
<!-- ===== Edit Product Modal ===== -->
<div id="editProductModal" class="modal" style="display:none;">
    <div class="modal-content">
        <span class="close" onclick="closeEditModal()">&times;</span>
        <h2>Edit Product</h2>
        <form id="editProductForm">
            <input type="hidden" id="editProductId">

            <div class="form-group">
                <label>Product Name</label>
                <input type="text" id="editProductName" class="form-control" required>
            </div>

            <div class="form-group">
                <label>SKU</label>
                <input type="text" id="editProductSku" class="form-control" required>
            </div>

            <div class="form-group">
                <label>Supplier</label>
                <select id="editProductSupplier" class="form-control" required></select>
            </div>

            <div class="form-group">
                <label>Price</label>
                <input type="number" id="editProductPrice" step="0.01" class="form-control" required>
            </div>

            <div class="form-group">
                <label>Stock</label>
                <input type="number" id="editProductStock" class="form-control" required>
            </div>

            <div style="text-align:right; margin-top:20px;">
                <button type="button" class="btn btn-secondary" onclick="closeEditModal()">Cancel</button>
                <button type="submit" class="btn btn-primary">Save Changes</button>
            </div>
        </form>
    </div>
</div>

<script>
var allProducts = [];
var filteredProducts = [];
var currentPage = 1;
var itemsPerPage = 20;

jQuery(document).ready(function() {
    loadProducts();
    setupEventListeners();
});

function loadProducts() {
    allProducts = [
        <c:forEach items="${products}" var="product" varStatus="status">
        {
            id: ${product.id},
            name: "<c:out value='${product.name}'/>",
            sku: "<c:out value='${product.sku}'/>",
            price: ${product.price},
            currentStock: ${product.currentStock},
            supplier: {
                name: "<c:out value='${product.supplier.name}'/>"
            }
        }<c:if test="${!status.last}">,</c:if>
        </c:forEach>
    ];
    
    filteredProducts = allProducts.slice();
    updateStatistics();
    populateSupplierFilter();
    renderTable();
}

function updateStatistics() {
    var total = allProducts.length;
    var inStock = 0;
    var lowStock = 0;
    var outStock = 0;
    
    for (var i = 0; i < allProducts.length; i++) {
        var stock = allProducts[i].currentStock;
        if (stock === 0) {
            outStock++;
        } else if (stock <= 10) {
            lowStock++;
        } else {
            inStock++;
        }
    }

    document.getElementById('total-count').textContent = total;
    document.getElementById('in-stock-count').textContent = inStock;
    document.getElementById('low-stock-count').textContent = lowStock;
    document.getElementById('out-stock-count').textContent = outStock;
}

function populateSupplierFilter() {
    var suppliers = [];
    var seen = {};
    
    for (var i = 0; i < allProducts.length; i++) {
        var name = allProducts[i].supplier.name;
        if (name && !seen[name]) {
            suppliers.push(name);
            seen[name] = true;
        }
    }
    
    var select = document.getElementById('supplier-filter');
    for (var j = 0; j < suppliers.length; j++) {
        var option = document.createElement('option');
        option.value = suppliers[j];
        option.textContent = suppliers[j];
        select.appendChild(option);
    }
}

function applyFilters() {
    var searchTerm = document.getElementById('search-input').value.toLowerCase();
    var statusFilter = document.getElementById('status-filter').value;
    var supplierFilter = document.getElementById('supplier-filter').value;

    filteredProducts = [];
    
    for (var i = 0; i < allProducts.length; i++) {
        var p = allProducts[i];
        var matchesSearch = !searchTerm || 
            p.name.toLowerCase().indexOf(searchTerm) > -1 || 
            p.sku.toLowerCase().indexOf(searchTerm) > -1;
        
        var matchesStatus = !statusFilter || 
            (statusFilter === 'in-stock' && p.currentStock > 10) ||
            (statusFilter === 'low-stock' && p.currentStock > 0 && p.currentStock <= 10) ||
            (statusFilter === 'out-of-stock' && p.currentStock === 0);
        
        var matchesSupplier = !supplierFilter || 
            (p.supplier && p.supplier.name === supplierFilter);

        if (matchesSearch && matchesStatus && matchesSupplier) {
            filteredProducts.push(p);
        }
    }

    applySorting();
    currentPage = 1;
    renderTable();
}

function applySorting() {
    var sortBy = document.getElementById('sort-select').value;
    
    filteredProducts.sort(function(a, b) {
        switch(sortBy) {
            case 'name-asc':
                return a.name.localeCompare(b.name);
            case 'name-desc':
                return b.name.localeCompare(a.name);
            case 'price-asc':
                return a.price - b.price;
            case 'price-desc':
                return b.price - a.price;
            case 'stock-asc':
                return a.currentStock - b.currentStock;
            case 'stock-desc':
                return b.currentStock - a.currentStock;
            default:
                return 0;
        }
    });
}

function renderTable() {
    var tbody = document.getElementById('products-tbody');
    var start = (currentPage - 1) * itemsPerPage;
    var end = start + itemsPerPage;
    var pageProducts = filteredProducts.slice(start, end);

    document.getElementById('showing-count').textContent = 
        'Showing ' + (start + 1) + '-' + Math.min(end, filteredProducts.length) + ' of ' + filteredProducts.length + ' products';

    if (pageProducts.length === 0) {
        tbody.innerHTML = '<tr><td colspan="7"><div class="empty-state">' +
            '<i class="fas fa-box-open"></i>' +
            '<h4>No Products Found</h4>' +
            '<p>Try adjusting your filters or add a new product</p>' +
            '</div></td></tr>';
        return;
    }

    var html = '';
    for (var i = 0; i < pageProducts.length; i++) {
        var p = pageProducts[i];
        var status = getStockStatus(p.currentStock);
        var supplierName = p.supplier.name || 'N/A';
        
        html += '<tr>' +
            '<td><div class="product-info">' +
                '<div class="product-img-placeholder"><i class="fas fa-box"></i></div>' +
                '<div class="product-details">' +
                    '<h6>' + escapeHtml(p.name) + '</h6>' +
                    '<small>ID: ' + p.id + '</small>' +
                '</div>' +
            '</div></td>' +
            '<td><code>' + escapeHtml(p.sku) + '</code></td>' +
            '<td>' + escapeHtml(supplierName) + '</td>' +
            '<td><strong>$' + p.price.toFixed(2) + '</strong></td>' +
            '<td><strong>' + p.currentStock + '</strong></td>' +
            '<td><span class="badge badge-' + status.badgeClass + '">' + status.text + '</span></td>' +
            '<td><div class="action-buttons">' +
                '<button class="btn btn-sm btn-warning" onclick="editProduct(' + p.id + ')"><i class="fas fa-edit"></i> Edit</button>' +
                '<button class="btn btn-sm btn-danger" onclick="confirmDelete(' + p.id + ', \'' + escapeHtml(p.name) + '\')"><i class="fas fa-trash"></i> Delete</button>' +
            '</div></td>' +
        '</tr>';
    }

    tbody.innerHTML = html;
    renderPagination();
}

function getStockStatus(stock) {
    if (stock === 0) return { text: 'Out of Stock', badgeClass: 'danger' };
    if (stock <= 10) return { text: 'Low Stock', badgeClass: 'warning' };
    return { text: 'In Stock', badgeClass: 'success' };
}

function renderPagination() {
    var totalPages = Math.ceil(filteredProducts.length / itemsPerPage);
    var pagination = document.getElementById('pagination');
    
    if (totalPages <= 1) {
        pagination.innerHTML = '';
        return;
    }

    var html = '<button onclick="changePage(' + (currentPage - 1) + ')" ' + 
        (currentPage === 1 ? 'disabled' : '') + '><i class="fas fa-chevron-left"></i></button>';

    for (var i = 1; i <= totalPages; i++) {
        if (i === 1 || i === totalPages || (i >= currentPage - 2 && i <= currentPage + 2)) {
            html += '<button onclick="changePage(' + i + ')" class="' + 
                (i === currentPage ? 'active' : '') + '">' + i + '</button>';
        } else if (i === currentPage - 3 || i === currentPage + 3) {
            html += '<button disabled>...</button>';
        }
    }

    html += '<button onclick="changePage(' + (currentPage + 1) + ')" ' + 
        (currentPage === totalPages ? 'disabled' : '') + '><i class="fas fa-chevron-right"></i></button>';

    pagination.innerHTML = html;
}

function changePage(page) {
    var totalPages = Math.ceil(filteredProducts.length / itemsPerPage);
    if (page < 1 || page > totalPages) return;
    currentPage = page;
    renderTable();
    window.scrollTo({ top: 0, behavior: 'smooth' });
}

function setupEventListeners() {
    document.getElementById('search-input').addEventListener('input', debounce(applyFilters, 300));
    document.getElementById('status-filter').addEventListener('change', applyFilters);
    document.getElementById('supplier-filter').addEventListener('change', applyFilters);
    document.getElementById('sort-select').addEventListener('change', function() {
        applySorting();
        renderTable();
    });
}

<%--
function editProduct(id) {
    window.location.href = '<c:url value="/admin/products/edit/"/>' + id;
}

--%>

function editProduct(id) {
    const product = allProducts.find(p => p.id === id);
    if (!product) return;

    // Populate modal fields
    $('#editProductId').val(product.id);
    $('#editProductName').val(product.name);
    $('#editProductSku').val(product.sku);
    $('#editProductPrice').val(product.price);
    $('#editProductStock').val(product.currentStock);

    // Populate suppliers dropdown
    const supplierSelect = $('#editProductSupplier');
    supplierSelect.empty();
    const suppliers = [...new Set(allProducts.map(p => p.supplier.name))];
    suppliers.forEach(name => {
        const selected = (product.supplier.name === name) ? 'selected' : '';
        supplierSelect.append(`<option value="${name}" ${selected}>${name}</option>`);
    });

    $('#editProductModal').fadeIn(200);
}

function closeEditModal() {
    $('#editProductModal').fadeOut(200);
}

// ====== Handle Save ======
$('#editProductForm').on('submit', function(e) {
    e.preventDefault();

    const id = $('#editProductId').val();
    const updatedData = {
        name: $('#editProductName').val(),
        sku: $('#editProductSku').val(),
        price: parseFloat($('#editProductPrice').val()),
        currentStock: parseInt($('#editProductStock').val()),
        supplierName: $('#editProductSupplier').val()
    };

    $.ajax({
        url: '<c:url value="/api/admin/products/" />' + id,
        type: 'PUT',
        contentType: 'application/json',
        data: JSON.stringify(updatedData),
        success: function(response) {
            alert('Product updated successfully!');
            const index = allProducts.findIndex(p => p.id == id);
            if (index > -1) {
                allProducts[index].name = response.name;
                allProducts[index].sku = response.sku;
                allProducts[index].price = response.price;
                allProducts[index].currentStock = response.currentStock;
                allProducts[index].supplier.name = response.supplier.name;
            }
            applyFilters();
            closeEditModal();
        },
        error: function(xhr) {
            alert('Failed to update product: ' + (xhr.responseJSON?.message || 'Unknown error'));
        }
    });
});


function confirmDelete(id, name) {
    if (confirm('Are you sure you want to delete "' + name + '"?\n\nThis action cannot be undone.')) {
        deleteProduct(id);
    }
}

function deleteProduct(id) {
    jQuery.ajax({
        url: '<c:url value="/api/admin/products/"/>' + id,
        type: 'DELETE',
        success: function() {
            allProducts = allProducts.filter(function(p) { return p.id !== id; });
            applyFilters();
            updateStatistics();
            alert('Product deleted successfully!');
        },
        error: function(xhr) {
            var msg = 'Unknown error';
            if (xhr.responseJSON && xhr.responseJSON.message) {
                msg = xhr.responseJSON.message;
            }
            alert('Error deleting product: ' + msg);
        }
    });
}

function exportProducts() {
    var csv = 'ID,Name,SKU,Supplier,Price,Stock,Status\n';
    for (var i = 0; i < filteredProducts.length; i++) {
        var p = filteredProducts[i];
        var status = getStockStatus(p.currentStock).text;
        var supplier = p.supplier ? p.supplier.name : 'N/A';
        csv += p.id + ',"' + p.name + '","' + p.sku + '","' + supplier + '",' + 
               p.price + ',' + p.currentStock + ',"' + status + '"\n';
    }

    var blob = new Blob([csv], { type: 'text/csv' });
    var url = window.URL.createObjectURL(blob);
    var a = document.createElement('a');
    a.href = url;
    a.download = 'products-' + new Date().toISOString().split('T')[0] + '.csv';
    a.click();
    window.URL.revokeObjectURL(url);
}

function escapeHtml(text) {
    if (!text) return '';
    var div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}

function debounce(func, wait) {
    var timeout;
    return function() {
        var context = this;
        var args = arguments;
        var later = function() {
            timeout = null;
            func.apply(context, args);
        };
        clearTimeout(timeout);
        timeout = setTimeout(later, wait);
    };
}
</script>

<%@ include file="/WEB-INF/views/fragments/footer.jsp" %>