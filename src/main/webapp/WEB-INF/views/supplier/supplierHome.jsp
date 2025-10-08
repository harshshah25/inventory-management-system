<%--
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ include file="/WEB-INF/views/common/header.jsp" %>

<link rel="stylesheet" href="<c:url value='/resources/css/home.css'/>" />

<div class="container">
  <h2>Supplier Dashboard</h2>

  <section>
    <button id="showAdd">Add Product</button>
    <div id="addForm" style="display:none;margin-top:10px">
      <input id="p_name" placeholder="Name" />
      <input id="p_sku" placeholder="SKU" />
      <input id="p_price" placeholder="Price" type="number" step="0.01" />
      <textarea id="p_desc" placeholder="Description"></textarea>
      <button id="createBtn">Create</button>
    </div>
  </section>

  <section>
    <h3>Your Products</h3>
    <table id="productTable">
      <thead><tr><th>Name</th><th>SKU</th><th>Price</th><th>Stock</th><th>Actions</th></tr></thead>
      <tbody></tbody>
    </table>
  </section>
</div>

<%@ include file="/WEB-INF/views/fragments/footer.jsp" %>

<script>
const apiBase = window.location.origin + '<c:url value="/api" />';
const token = localStorage.getItem('jwt');

function authHeaders() {
  return { 'Content-Type': 'application/json', 'Authorization': 'Bearer ' + token };
}

async function loadProducts() {
  // GET /api/products?supplierId=...  (the backend returns all products; server will filter by supplier in service if needed)
  const res = await fetch('/inventory-management/api/products', { headers: { 'Authorization': 'Bearer ' + token } });
  const list = await res.json();
  // filter server-side might already give only supplier products; if not, UI can show all or filter by supplier id if available.
  const tbody = document.querySelector('#productTable tbody');
  tbody.innerHTML = '';
  list.forEach(p => {
    const tr = document.createElement('tr');
    tr.innerHTML = `<td>${p.name}</td><td>${p.sku}</td><td>${p.price}</td><td>${p.currentStock}</td>
                    <td>
                      <button onclick="editProduct(${p.id})">Edit</button>
                      <button onclick="deleteProduct(${p.id})">Delete</button>
                    </td>`;
    tbody.appendChild(tr);
  });
}

document.getElementById('showAdd').addEventListener('click', () => {
  document.getElementById('addForm').style.display = document.getElementById('addForm').style.display === 'none' ? 'block' : 'none';
});

document.getElementById('createBtn').addEventListener('click', async () => {
  const data = {
    name: document.getElementById('p_name').value,
    sku: document.getElementById('p_sku').value,
    description: document.getElementById('p_desc').value,
    price: parseFloat(document.getElementById('p_price').value)
  };
  const res = await fetch('/inventory-management/api/supplier/products', {
    method: 'POST',
    headers: authHeaders(),
    body: JSON.stringify(data)
  });
  if(res.ok) {
    alert('Created');
    loadProducts();
    document.getElementById('addForm').reset;
  } else {
    alert('Create failed: ' + res.status);
  }
});

async function editProduct(id) {
  const newName = prompt("New name (leave blank to keep)");
  if(newName === null) return;
  const newPrice = prompt("New price (leave blank to keep)");
  const dto = {};
  if(newName) dto.name = newName;
  if(newPrice) dto.price = parseFloat(newPrice);
  const res = await fetch(`/inventory-management/api/supplier/products/${id}`, {
    method: 'PUT',
    headers: authHeaders(),
    body: JSON.stringify(dto)
  });
  if(res.ok) { loadProducts(); } else alert('Update failed');
}

async function deleteProduct(id) {
  // suppliers shouldn't delete via provided API (delete is admin-only). If you want supplier delete, backend must allow.
  alert('Delete is admin-only per spec.');
}

loadProducts();
</script>

--%>


<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/views/common/header.jsp" %>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

<style>
    :root {
        --primary-blue: #4A90E2;
        --success-green: #7ED321;
        --warning-yellow: #F5A623;
        --danger-red: #D0021B;
        --light-bg: #F8FAFB;
        --dark-text: #2C3E50;
        --border-color: #E1E8ED;
    }
    
    body {
        background: var(--light-bg);
        font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
        color: var(--dark-text);
        margin: 0;
    }
    
    .top-nav {
        background: white;
        border-bottom: 1px solid var(--border-color);
        padding: 15px 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 2px 4px rgba(0,0,0,0.05);
    }
    
    .nav-left {
        display: flex;
        align-items: center;
        gap: 20px;
    }
    
    .menu-icon {
        font-size: 1.5rem;
        cursor: pointer;
        color: var(--dark-text);
    }
    
    .page-title {
        font-size: 1.1rem;
        font-weight: 600;
        color: var(--dark-text);
    }
    
    .nav-right {
        display: flex;
        align-items: center;
        gap: 20px;
    }
    
    .user-info {
        display: flex;
        align-items: center;
        gap: 10px;
    }
    
    .user-avatar {
        width: 35px;
        height: 35px;
        border-radius: 50%;
        background: var(--primary-blue);
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-weight: 600;
    }
    
    .container-main {
        padding: 30px;
        max-width: 1400px;
        margin: 0 auto;
    }
  <%--  
    .welcome-section {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 30px;
        border-radius: 12px;
        margin-bottom: 30px;
        box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
    }
   --%>
   
   
   .welcome-section {
	    background: linear-gradient(135deg, #00bfa5 0%, #ffb74d 100%);
	    color: white;
	    padding: 30px;
	    border-radius: 12px;
	    margin-bottom: 30px;
	    box-shadow: 0 4px 15px rgba(0, 191, 165, 0.3);
	} 
    .welcome-section h1 {
        margin: 0 0 10px 0;
        font-size: 1.8rem;
        font-weight: 700;
    }
    
    .welcome-section p {
        margin: 0;
        opacity: 0.95;
        font-size: 1rem;
    }
    
    .stats-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 20px;
        margin-bottom: 30px;
    }
    
    .stat-card {
        background: white;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        border-left: 4px solid;
        transition: transform 0.2s, box-shadow 0.2s;
    }
    
    .stat-card:hover {
        transform: translateY(-3px);
        box-shadow: 0 4px 15px rgba(0,0,0,0.12);
    }
    
    .stat-card.blue { border-left-color: var(--primary-blue); }
    .stat-card.green { border-left-color: var(--success-green); }
    .stat-card.yellow { border-left-color: var(--warning-yellow); }
    .stat-card.red { border-left-color: var(--danger-red); }
    
    .stat-label {
        font-size: 0.85rem;
        color: #7F8C8D;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        margin-bottom: 10px;
    }
    
    .stat-value {
        font-size: 2rem;
        font-weight: 700;
        color: var(--dark-text);
    }
    
    .stat-icon {
        float: right;
        font-size: 2.5rem;
        opacity: 0.15;
    }
    
    .action-buttons {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 15px;
        margin-bottom: 30px;
    }
    
    .action-btn {
        background: white;
        border: 2px solid var(--border-color);
        padding: 20px;
        border-radius: 10px;
        text-align: center;
        cursor: pointer;
        transition: all 0.3s;
        text-decoration: none;
        color: var(--dark-text);
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: 10px;
    }
    
    .action-btn:hover {
        border-color: var(--primary-blue);
        background: var(--primary-blue);
        color: white;
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(74, 144, 226, 0.3);
    }
    
    .action-btn i {
        font-size: 2rem;
    }
    
    .action-btn span {
        font-weight: 600;
        font-size: 0.95rem;
    }
    
    .card {
        background: white;
        border-radius: 12px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        margin-bottom: 25px;
        overflow: hidden;
    }
    
    .card-header {
        padding: 20px 25px;
        border-bottom: 1px solid var(--border-color);
        display: flex;
        justify-content: space-between;
        align-items: center;
        background: #F8FAFB;
    }
    
    .card-header h3 {
        margin: 0;
        font-size: 1.1rem;
        font-weight: 600;
        color: var(--dark-text);
    }
    
    .card-body {
        padding: 25px;
    }
    
    .table-wrapper {
        overflow-x: auto;
        max-height: 400px;
    }
    
    table {
        width: 100%;
        border-collapse: collapse;
    }
    
    thead th {
        position: sticky;
        top: 0;
        background: #F8FAFB;
        padding: 12px;
        text-align: left;
        font-size: 0.8rem;
        font-weight: 600;
        color: #7F8C8D;
        text-transform: uppercase;
        border-bottom: 2px solid var(--border-color);
    }
    
    tbody td {
        padding: 15px 12px;
        border-bottom: 1px solid #F0F3F5;
        font-size: 0.9rem;
    }
    
    tbody tr:hover {
        background: #F8FAFB;
    }
    
    .status-badge {
        padding: 5px 12px;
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
    
    .status-low {
        background: #FFEBEE;
        color: #C62828;
    }
    
    .btn {
        padding: 8px 16px;
        border-radius: 6px;
        font-size: 0.85rem;
        font-weight: 600;
        cursor: pointer;
        border: none;
        transition: all 0.2s;
        display: inline-flex;
        align-items: center;
        gap: 6px;
        text-decoration: none;
    }
    
    .btn-primary {
        background: var(--primary-blue);
        color: white;
    }
    
    .btn-primary:hover {
        background: #357ABD;
    }
    
    .btn-sm {
        padding: 5px 10px;
        font-size: 0.75rem;
    }
    
    .btn-outline {
        background: white;
        border: 1px solid var(--border-color);
        color: var(--dark-text);
    }
    
    .search-box {
        padding: 10px 15px;
        border: 1px solid var(--border-color);
        border-radius: 6px;
        width: 250px;
        font-size: 0.9rem;
    }
    
    .search-box:focus {
        outline: none;
        border-color: var(--primary-blue);
    }
    
    @media (max-width: 768px) {
        .container-main {
            padding: 15px;
        }
        .stats-grid {
            grid-template-columns: 1fr;
        }
    }
</style>

<div class="top-nav">
    <div class="nav-left">
        <div class="menu-icon"><i class="fas fa-bars"></i></div>
        <div class="page-title">Supplier Dashboard</div>
    </div>
    <div class="nav-right">
        <div class="user-info">
            <span id="username-display">Supplier</span>
        </div>
    </div>
</div>

<div class="container-main">
    <div class="welcome-section">
        <h1>Welcome back, <span id="supplier-name">Supplier</span>!</h1>
        <p>Manage your products and monitor inventory status</p>
    </div>
    
    <div class="stats-grid">
        <div class="stat-card blue">
            <i class="fas fa-box stat-icon"></i>
            <div class="stat-label">Total Products</div>
            <div class="stat-value" id="total-products">0</div>
        </div>
        <div class="stat-card green">
            <i class="fas fa-check-circle stat-icon"></i>
            <div class="stat-label">In Stock</div>
            <div class="stat-value" id="in-stock">0</div>
        </div>
        <div class="stat-card yellow">
            <i class="fas fa-exclamation-triangle stat-icon"></i>
            <div class="stat-label">Low Stock</div>
            <div class="stat-value" id="low-stock">0</div>
        </div>
        <div class="stat-card red">
            <i class="fas fa-times-circle stat-icon"></i>
            <div class="stat-label">Out of Stock</div>
            <div class="stat-value" id="out-stock">0</div>
        </div>
    </div>
    
    <div class="action-buttons">
        <a href="/inventory-management/supplier/products" class="action-btn">
            <i class="fas fa-box-open"></i>
            <span>My Products</span>
        </a>
        <a href="/inventory-management/supplier/inventory" class="action-btn">
            <i class="fas fa-chart-line"></i>
            <span>View Inventory Status</span>
        </a>
        <a href="/inventory-management/supplier/profile" class="action-btn">
            <i class="fas fa-user-cog"></i>
            <span>Account Settings</span>
        </a>
        <a href="/inventory-management/logout" class="action-btn">
            <i class="fas fa-sign-out-alt"></i>
            <span>Logout</span>
        </a>
    </div>
    
    <div class="card">
        <div class="card-header">
            <h3><i class="fas fa-boxes"></i> My Products</h3>
            <div>
                <input type="text" class="search-box" id="product-search" placeholder="Search products...">
                <a href="/inventory-management/supplier/products/new" class="btn btn-primary">
                    <i class="fas fa-plus"></i> New Product
                </a>
            </div>
        </div>
        <div class="card-body">
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>Product ID</th>
                            <th>Product Name</th>
                            <th>SKU</th>
                            <th>Price</th>
                            <th>Current Stock</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody id="products-table">
                        <tr>
                            <td colspan="6" style="text-align: center; padding: 40px;">
                                <i class="fas fa-spinner fa-spin" style="font-size: 2rem; color: #7F8C8D;"></i>
                                <div style="margin-top: 10px; color: #7F8C8D;">Loading products...</div>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    <div class="card">
        <div class="card-header">
            <h3><i class="fas fa-exclamation-circle"></i> Low Stock Alerts</h3>
            <span class="btn btn-sm btn-outline" onclick="loadLowStockProducts()">
                <i class="fas fa-sync-alt"></i> Refresh
            </span>
        </div>
        <div class="card-body">
            <div class="table-wrapper" style="max-height: 250px;">
                <table>
                    <thead>
                        <tr>
                            <th>Product</th>
                            <th>SKU</th>
                            <th>Current Stock</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody id="low-stock-table">
                        <tr><td colspan="4" style="text-align: center;">No low stock items</td></tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script>
var allProducts = [];
var currentSupplierId = null;

$(document).ready(function() {
    getCurrentUser();
    loadSupplierProducts();
    
    // Search functionality
    $('#product-search').on('keyup', function() {
        var term = $(this).value.toLowerCase();
        var filtered = term ? allProducts.filter(function(p) {
            return p.name.toLowerCase().includes(term) || p.sku.toLowerCase().includes(term);
        }) : allProducts;
        renderProductsTable(filtered);
    });
});

<%--
function getCurrentUser() {
    $.ajax({
        url: '/inventory-management/api/user/current',
        type: 'GET',
        success: function(user) {
            if (user && user.supplier) {
                currentSupplierId = user.supplier.id;
                var supplierName = user.supplier.name || 'Supplier';
                $('#supplier-name').text(supplierName);
                $('#username-display').text(user.username);
                $('#user-avatar').text(user.username.charAt(0).toUpperCase());
            }
        },
        error: function() {
            // If current user endpoint doesn't exist, try to get from session
            console.log('User info not available');
        }
    });
}
--%>

function getCurrentUser() {
    const token = localStorage.getItem('jwtToken');
    $.ajax({
        url: '/inventory-management/api/user/current',
        type: 'GET',
        headers: {
            'Authorization': 'Bearer ' + token
        },
        success: function(user) {
            if (user && user.supplier) {
                currentSupplierId = user.supplier.id;
                var supplierName = user.supplier.name || 'Supplier';
                $('#supplier-name').text(supplierName);
                $('#username-display').text(user.username);
                $('#user-avatar').text(user.username.charAt(0).toUpperCase());
            }
        },
        error: function() {
            console.log('User info not available');
        }
    });
}

<%--
function loadSupplierProducts() {
    $.ajax({
        url: '/inventory-management/api/supplier/products',
        type: 'GET',
        success: function(products) {
            allProducts = products;
            updateStats(products);
            renderProductsTable(products);
            renderLowStockTable(products);
        },
        error: function(xhr) {
            $('#products-table').html('<tr><td colspan="6" style="text-align: center; color: var(--danger-red);">Error loading products: ' + 
                (xhr.responseJSON ? xhr.responseJSON.message : 'Server error') + '</td></tr>');
        }
    });
}
--%>

function loadSupplierProducts() {
    const token = localStorage.getItem('jwtToken');
    $.ajax({
        url: '/inventory-management/api/supplier/products',
        type: 'GET',
        headers: {
            'Authorization': 'Bearer ' + token
        },
        success: function(products) {
            allProducts = products;
            updateStats(products);
            renderProductsTable(products);
            renderLowStockTable(products);
        },
        error: function(xhr) {
            $('#products-table').html('<tr><td colspan="6" style="text-align: center; color: var(--danger-red);">Error loading products: ' +
                (xhr.responseJSON ? xhr.responseJSON.message : 'Server error') + '</td></tr>');
        }
    });
}
function updateStats(products) {
    var total = products.length;
    var inStock = products.filter(function(p) { return p.currentStock > 10; }).length;
    var low = products.filter(function(p) { return p.currentStock > 0 && p.currentStock <= 10; }).length;
    var out = products.filter(function(p) { return p.currentStock === 0; }).length;
    
    $('#total-products').text(total);
    $('#in-stock').text(inStock);
    $('#low-stock').text(low);
    $('#out-stock').text(out);
}

function renderProductsTable(products) {
    var tbody = $('#products-table');
    tbody.empty();
    
    if (products.length === 0) {
        tbody.html('<tr><td colspan="6" style="text-align: center; padding: 40px; color: #7F8C8D;">No products found</td></tr>');
        return;
    }
    
    products.forEach(function(p) {
        var statusClass = p.currentStock === 0 ? 'status-low' : 
                         (p.currentStock <= 10 ? 'status-pending' : 'status-completed');
        var statusText = p.currentStock === 0 ? 'Out of Stock' : 
                        (p.currentStock <= 10 ? 'Low Stock' : 'In Stock');
        
        var row = '<tr>' +
                  '<td>#' + p.id + '</td>' +
                  '<td>' + escapeHtml(p.name) + '</td>' +
                  '<td>' + escapeHtml(p.sku) + '</td>' +
                  '<td>$' + p.price.toFixed(2) + '</td>' +
                  '<td><strong>' + p.currentStock + '</strong></td>' +
                  '<td><span class="status-badge ' + statusClass + '">' + statusText + '</span></td>' +
                  '</tr>';
        tbody.append(row);
    });
}

function renderLowStockTable(products) {
    var lowStock = products.filter(function(p) { return p.currentStock <= 10; });
    var tbody = $('#low-stock-table');
    tbody.empty();
    
    if (lowStock.length === 0) {
        tbody.html('<tr><td colspan="4" style="text-align: center; color: #7F8C8D;">No low stock items</td></tr>');
        return;
    }
    
    lowStock.forEach(function(p) {
        var statusClass = p.currentStock === 0 ? 'status-low' : 'status-pending';
        var statusText = p.currentStock === 0 ? 'Out' : 'Low';
        
        var row = '<tr>' +
                  '<td>' + escapeHtml(p.name) + '</td>' +
                  '<td>' + escapeHtml(p.sku) + '</td>' +
                  '<td>' + p.currentStock + '</td>' +
                  '<td><span class="status-badge ' + statusClass + '">' + statusText + '</span></td>' +
                  '</tr>';
        tbody.append(row);
    });
}

function loadLowStockProducts() {
    loadSupplierProducts();
}

function escapeHtml(text) {
    if (!text) return '';
    var div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}
</script>

<%@ include file="/WEB-INF/views/fragments/footer.jsp" %>
