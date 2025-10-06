<%--
<%@ include file="/WEB-INF/views/fragments/header.jsp" %>
<h2>Admin Dashboard</h2>

<section id="products">
    <h3>Products</h3>
    <table id="productTable">
        <thead>
            <tr><th>Name</th><th>SKU</th><th>Price</th><th>Stock</th><th>Actions</th></tr>
        </thead>
        <tbody></tbody>
    </table>
</section>

<section id="suppliers">
    <h3>Suppliers</h3>
    <table id="supplierTable">
        <thead>
            <tr><th>Name</th><th>Email</th><th>Actions</th></tr>
        </thead>
        <tbody></tbody>
    </table>
</section>

<script>
const token = localStorage.getItem("jwt");

function loadProducts() {
    $.ajax({
        url: "${pageContext.request.contextPath}/api/product",
        headers: { "Authorization": "Bearer " + token },
        success: function(data) {
            let rows = "";
            data.forEach(p => {
                rows += `<tr>
                    <td>${p.name}</td>
                    <td>${p.sku}</td>
                    <td>${p.price}</td>
                    <td>${p.stockQuantity}</td>
                    <td>
                        <button onclick="deleteProduct(${p.id})">Delete</button>
                    </td>
                </tr>`;
            });
            $("#productTable tbody").html(rows);
        }
    });
}

function loadSuppliers() {
    $.ajax({
        url: "${pageContext.request.contextPath}/api/supplier",
        headers: { "Authorization": "Bearer " + token },
        success: function(data) {
            let rows = "";
            data.forEach(s => {
                rows += `<tr>
                    <td>${s.name}</td>
                    <td>${s.email}</td>
                    <td>
                        <button onclick="deleteSupplier(${s.id})">Delete</button>
                    </td>
                </tr>`;
            });
            $("#supplierTable tbody").html(rows);
        }
    });
}

function deleteProduct(id){
    $.ajax({
        url: "${pageContext.request.contextPath}/api/product/" + id,
        method: "DELETE",
        headers: { "Authorization": "Bearer " + token },
        success: loadProducts
    });
}

function deleteSupplier(id){
    $.ajax({
        url: "${pageContext.request.contextPath}/api/supplier/" + id,
        method: "DELETE",
        headers: { "Authorization": "Bearer " + token },
        success: loadSuppliers
    });
}

$(document).ready(() => {
    loadProducts();
    loadSuppliers();
});
</script>
<%@ include file="/WEB-INF/views/fragments/footer.jsp" %>
--%>



<%--

<%@ include file="/WEB-INF/views/fragments/header.jsp" %>
<link rel="stylesheet" href="<c:url value='/WEB-INF/views/css/home.css' />">

<div class="container">
  <h2>Admin Dashboard</h2>

  <section id="products">
    <h3>Products</h3>
    <table id="adminProductsTable">
      <thead>
        <tr>
          <th>Name</th>
          <th>SKU</th>
          <th>Price</th>
          <th>Stock</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody></tbody>
    </table>
  </section>

  <section id="adjustInventory">
    <h3>Adjust Inventory</h3>
    <form id="adjustForm">
      <select id="productSelect"></select>
      <input type="number" id="quantity" placeholder="Quantity to adjust">
      <button type="submit">Adjust</button>
    </form>
  </section>

  <section id="suppliers">
    <h3>Suppliers</h3>
    <table id="adminSuppliersTable">
      <thead>
        <tr><th>Name</th><th>Email</th></tr>
      </thead>
      <tbody></tbody>
    </table>
  </section>
</div>

<%@ include file="/WEB-INF/views/fragments/footer.jsp" %>

<script>
const token = localStorage.getItem('jwt');

async function loadProducts() {
  const res = await fetch('/inventory-management/api/products', {
    headers: { 'Authorization': 'Bearer ' + token }
  });
  const products = await res.json();

  const tbody = document.querySelector("#adminProductsTable tbody");
  const select = document.getElementById("productSelect");
  tbody.innerHTML = ''; select.innerHTML = '';
  products.forEach(p => {
    tbody.innerHTML += `<tr>
      <td>${p.name}</td><td>${p.sku}</td><td>${p.price}</td><td>${p.currentStock}</td>
      <td><button onclick="deleteProduct(${p.id})">Delete</button></td>
    </tr>`;
    select.innerHTML += `<option value="${p.id}">${p.name}</option>`;
  });
}

async function deleteProduct(id){
  if(confirm("Delete this product?")){
    await fetch(`/inventory-management/api/admin/products/${id}`, {
      method: 'DELETE',
      headers: { 'Authorization': 'Bearer ' + token }
    });
    loadProducts();
  }
}

document.getElementById('adjustForm').addEventListener('submit', async e => {
  e.preventDefault();
  const dto = {
    productId: parseInt(productSelect.value),
    quantityChange: parseInt(quantity.value)
  };
  const res = await fetch('/inventory-management/api/admin/inventory/adjust', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', 'Authorization': 'Bearer ' + token },
    body: JSON.stringify(dto)
  });
  if (res.ok) { alert('Stock adjusted!'); loadProducts(); }
});

async function loadSuppliers(){
  const res = await fetch('/inventory-management/api/suppliers', {
    headers: { 'Authorization': 'Bearer ' + token }
  });
  const data = await res.json();
  const tbody = document.querySelector("#adminSuppliersTable tbody");
  tbody.innerHTML = '';
  data.forEach(s => {
    tbody.innerHTML += `<tr><td>${s.name}</td><td>${s.email}</td></tr>`;
  });
}

loadProducts();
loadSuppliers();
</script>

--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/views/common/header.jsp" %>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js@3.9.1/dist/chart.min.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

<style>
    :root {
        --primary: #4e73df;
        --success: #1cc88a;
        --warning: #f6c23e;
        --danger: #e74a3b;
        --light-bg: #f8f9fc;
    }
    body { background: var(--light-bg); font-family: 'Segoe UI', Tahoma, sans-serif; }
    .dashboard-container { padding: 20px; }
    .page-heading { display: flex; justify-content: space-between; margin-bottom: 25px; }
    .stats-row { display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 20px; margin-bottom: 25px; }
    .stat-card { background: white; border-radius: 8px; padding: 20px; border-left: 4px solid; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
    .stat-card.primary { border-left-color: var(--primary); }
    .stat-card.success { border-left-color: var(--success); }
    .stat-card.warning { border-left-color: var(--warning); }
    .stat-card.danger { border-left-color: var(--danger); }
    .stat-value { font-size: 1.5rem; font-weight: bold; color: #5a5c69; }
    .stat-label { font-size: 0.7rem; font-weight: bold; text-transform: uppercase; margin-bottom: 5px; }
    .stat-card.primary .stat-label { color: var(--primary); }
    .stat-card.success .stat-label { color: var(--success); }
    .stat-card.warning .stat-label { color: var(--warning); }
    .stat-card.danger .stat-label { color: var(--danger); }
    .content-grid { display: grid; grid-template-columns: 2fr 1fr; gap: 20px; margin-bottom: 20px; }
    .card { background: white; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); margin-bottom: 20px; }
    .card-header { padding: 15px 20px; background: linear-gradient(180deg, #f8f9fc 0%, #eaecf4 100%); border-bottom: 1px solid #e3e6f0; display: flex; justify-content: space-between; align-items: center; }
    .card-header h6 { margin: 0; font-weight: bold; color: var(--primary); }
    .card-body { padding: 20px; }
    .table-container { overflow-x: auto; max-height: 400px; }
    table { width: 100%; border-collapse: collapse; }
    thead th { position: sticky; top: 0; background: #f8f9fc; padding: 12px; text-align: left; font-size: 0.8rem; font-weight: bold; color: #858796; text-transform: uppercase; border-bottom: 2px solid #e3e6f0; }
    tbody td { padding: 12px; border-bottom: 1px solid #e3e6f0; font-size: 0.85rem; }
    tbody tr:hover { background: #f8f9fc; }
    .badge { padding: 4px 10px; border-radius: 4px; font-size: 0.75rem; font-weight: bold; color: white; }
    .badge-success { background: var(--success); }
    .badge-warning { background: var(--warning); }
    .badge-danger { background: var(--danger); }
    .badge-info { background: #36b9cc; }
    .btn { padding: 8px 16px; border: none; border-radius: 4px; cursor: pointer; font-size: 0.85rem; }
    .btn-primary { background: var(--primary); color: white; }
    .btn-success { background: var(--success); color: white; }
    .btn-sm { padding: 4px 10px; font-size: 0.75rem; }
    .form-control { width: 100%; padding: 10px; border: 1px solid #d1d3e2; border-radius: 4px; font-size: 0.85rem; }
    .form-group { margin-bottom: 15px; }
    .form-group label { display: block; font-size: 0.85rem; font-weight: bold; margin-bottom: 5px; }
    .quick-actions { display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 15px; }
    .quick-action-btn { padding: 20px; background: white; border: 2px solid #e3e6f0; border-radius: 8px; text-align: center; cursor: pointer; transition: all 0.2s; }
    .quick-action-btn:hover { border-color: var(--primary); }
    .quick-action-btn i { font-size: 2rem; color: var(--primary); margin-bottom: 10px; display: block; }
    .chart-container { position: relative; height: 300px; }
    @media (max-width: 768px) { .content-grid { grid-template-columns: 1fr; } }
</style>

<div class="dashboard-container">

	<div class="page-heading"
		style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
		<!-- Left Section -->
		<div>
			<p style="margin: 0; font-size: 18px; font-weight: 500;">Welcome
				Administrator</p>
		</div>

		<!-- Right Section (Buttons) -->
		<div style="display: flex; gap: 8px;">

			<button class="btn btn-primary"
				style="padding: 5px 10px; font-size: 13px; border-radius: 4px;"
				onclick="window.location.href='${pageContext.request.contextPath}/admin/profile'">
				<i class="fas fa-user-circle"></i> Profile
			</button>

			<button class="btn btn-success"
				style="padding: 5px 10px; font-size: 13px; border-radius: 4px;"
				onclick="window.location.href='/inventory-management/admin/products'">
				<i class="fas fa-box-open"></i> View Products
			</button>
			<button class="btn btn-secondary"
				style="padding: 5px 10px; font-size: 13px; border-radius: 4px;"
				onclick="location.reload()">
				<i class="fas fa-sync-alt"></i> Refresh
			</button>
			<button class="btn btn-danger"
				style="padding: 5px 10px; font-size: 13px; border-radius: 4px;"
				onclick="window.location.href='/inventory-management/login'">
				<i class="fas fa-sign-out-alt"></i> Logout
			</button>
		</div>
	</div>

	<div style="margin-top: 10px;">
  <h1 style="margin: 0;">Admin Dashboard</h1>
  <p style="color: #858796; margin-top: 5px;">Welcome back, Administrator</p>
</div>
	

	<div class="stats-row">
		<div class="stat-card primary">
			<div class="stat-label">Total Products</div>
			<div class="stat-value" id="total-products">0</div>
		</div>
		<div class="stat-card success">
			<div class="stat-label">In Stock</div>
			<div class="stat-value" id="in-stock">0</div>
		</div>
		<div class="stat-card warning">
			<div class="stat-label">Low Stock</div>
			<div class="stat-value" id="low-stock">0</div>
		</div>
		<div class="stat-card danger">
			<div class="stat-label">Out of Stock</div>
			<div class="stat-value" id="out-stock">0</div>
		</div>
	</div>

	<div class="content-grid">
		<div>
			<div class="card">
				<div class="card-header">
					<h6>
						<i class="fas fa-chart-area"></i> Inventory Overview
					</h6>
				</div>
				<div class="card-body">
					<div class="chart-container">
						<canvas id="inventoryChart"></canvas>
					</div>
				</div>
			</div>

			<div class="card">
				<div class="card-header">
					<h6>
						<i class="fas fa-history"></i> Recent Changes
					</h6>
				</div>
				<div class="card-body">
					<div class="table-container">
						<table>
							<thead>
								<tr>
									<th>Product</th>
									<th>Type</th>
									<th>Qty</th>
									<th>Result</th>
								</tr>
							</thead>
							<tbody id="recent-changes">
								<tr>
									<td colspan="4" style="text-align: center;">Loading...</td>
								</tr>
							</tbody>
						</table>
					</div>
				</div>
			</div>
		</div>

		<div>
			<div class="card">
				<div class="card-header">
					<h6>
						<i class="fas fa-bolt"></i> Quick Actions
					</h6>
				</div>
				<div class="card-body">
					<div class="quick-actions">

						<div class="quick-action-btn"
							onclick="window.location.href='/inventory-management/admin/manageInventory'">
							<i class="fas fa-edit"></i> <span>Manage Inventory</span>
						</div>

						<div class="quick-action-btn"
							onclick="window.location.href='/inventory-management/admin/suppliers'">
							<i class="fas fa-truck"></i> <span>Manage Suppliers</span>
						</div>

						<div class="quick-action-btn" onclick="exportReport()">
							<i class="fas fa-file-export"></i> <span>Export</span>
						</div>

						<div class="quick-action-btn"
							onclick="window.location.href='/inventory-management/admin/reports'">
							<i class="fas fa-chart-bar"></i> <span>Generate Reports</span>
						</div>

					</div>

				</div>

				<div class="card">
				<div class="card-header">
					<h6>
						<i class="fas fa-bell"></i> Stock Alerts
					</h6>
				</div>
				<div class="card-body">
					<div class="table-container" style="max-height: 250px;">
						<table>
							<thead>
								<tr>
									<th>Product</th>
									<th>Stock</th>
								</tr>
							</thead>
							<tbody id="stock-alerts">
								<tr>
									<td colspan="2" style="text-align: center;">No alerts</td>
								</tr>
							</tbody>
						</table>
					</div>
				</div>
			</div>
		</div>
	</div>

	<div class="card">
		<div class="card-header">
			<h6>
				<i class="fas fa-table"></i> Product Inventory
			</h6>
			<div>
				<input type="text" id="search-product" class="form-control"
					placeholder="Search..."
					style="width: 200px; display: inline-block;">
			</div>
		</div>
		<div class="card-body">
			<div class="table-container">
				<table>
					<thead>
						<tr>
							<th>ID</th>
							<th>Name</th>
							<th>SKU</th>
							<th>Price</th>
							<th>Stock</th>
							<th>Status</th>
							<th>Actions</th>
						</tr>
					</thead>
					<tbody id="products-table">
						<tr>
							<td colspan="7" style="text-align: center;">Loading...</td>
						</tr>
					</tbody>
				</table>
			</div>
		</div>
	</div>
</div>




<script>
var allProducts = [];
var chart = null;

$(document).ready(function() {
    loadProducts();
});

function loadProducts() {
    $.ajax({
        url: '/inventory-management/api/products?limit=1000',
        type: 'GET',
        success: function(products) {
            allProducts = products;
            updateStats();
            renderTable(products);
            renderAlerts(products);
            renderChart(products);
        }
    });
}

function updateStats() {
    var total = allProducts.length;
    var inStock = allProducts.filter(function(p) { return p.currentStock > 10; }).length;
    var low = allProducts.filter(function(p) { return p.currentStock > 0 && p.currentStock <= 10; }).length;
    var out = allProducts.filter(function(p) { return p.currentStock === 0; }).length;
    document.getElementById('total-products').textContent = total;
    document.getElementById('in-stock').textContent = inStock;
    document.getElementById('low-stock').textContent = low;
    document.getElementById('out-stock').textContent = out;
}
<%--
function renderTable(products) {
    var html = '';
    products.slice(0, 50).forEach(function(p) {
        var badge = p.currentStock === 0 ? 'danger' : (p.currentStock <= 10 ? 'warning' : 'success');
        var status = p.currentStock === 0 ? 'Out of Stock' : (p.currentStock <= 10 ? 'Low Stock' : 'In Stock');
        html += '<tr><td>' + p.id + '</td><td>' + safe(p.name) + '</td><td>' + safe(p.sku) + 
                '</td><td>$' + p.price.toFixed(2) + '</td><td>' + p.currentStock + 
                '</td><td><span class="badge badge-' + badge + '">' + status + 
                '</span></td><td><button class="btn btn-sm btn-success" onclick="quickAdj(' + p.id + 
                ')">Adjust</button></td></tr>';
    });
    document.getElementById('products-table').innerHTML = html;
}
--%>

function renderTable(products) {
    var html = '';
    products.slice(0, 50).forEach(function(p) {
        var badge = p.currentStock === 0 ? 'danger' : (p.currentStock <= 10 ? 'warning' : 'success');
        var status = p.currentStock === 0 ? 'Out of Stock' : (p.currentStock <= 10 ? 'Low Stock' : 'In Stock');
        html += '<tr>' +
                    '<td>' + p.id + '</td>' +
                    '<td>' + safe(p.name) + '</td>' +
                    '<td>' + safe(p.sku) + '</td>' +
                    '<td>$' + p.price.toFixed(2) + '</td>' +
                    '<td>' + p.currentStock + '</td>' +
                    '<td><span class="badge badge-' + badge + '">' + status + '</span></td>' +
                    '<td>' +
                        '<a href="/inventory-management/admin/manageInventory" class="btn btn-sm btn-success">Manage</a>' +
                    '</td>' +
                '</tr>';
    });
    document.getElementById('products-table').innerHTML = html;
}

function renderAlerts(products) {
    var alerts = products.filter(function(p) { return p.currentStock <= 10; }).slice(0, 10);
    var html = '';
    if (alerts.length === 0) {
        html = '<tr><td colspan="2" style="text-align: center;">No alerts</td></tr>';
    } else {
        alerts.forEach(function(p) {
            var badge = p.currentStock === 0 ? 'danger' : 'warning';
            html += '<tr><td>' + safe(p.name) + '</td><td><span class="badge badge-' + badge + '">' + 
                    p.currentStock + '</span></td></tr>';
        });
    }
    document.getElementById('stock-alerts').innerHTML = html;
}

function renderChart(products) {
    var ctx = document.getElementById('inventoryChart').getContext('2d');
    var data = {};
    products.forEach(function(p) {
        var sup = (p.supplier && p.supplier.name) ? p.supplier.name : 'Unknown';
        if (!data[sup]) data[sup] = {in: 0, low: 0, out: 0};
        if (p.currentStock === 0) data[sup].out++;
        else if (p.currentStock <= 10) data[sup].low++;
        else data[sup].in++;
    });
    var labels = Object.keys(data).slice(0, 6);
    if (chart) chart.destroy();
    chart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: labels,
            datasets: [{
                label: 'In Stock',
                data: labels.map(function(l) { return data[l].in; }),
                backgroundColor: 'rgba(28, 200, 138, 0.8)'
            }, {
                label: 'Low Stock',
                data: labels.map(function(l) { return data[l].low; }),
                backgroundColor: 'rgba(246, 194, 62, 0.8)'
            }, {
                label: 'Out of Stock',
                data: labels.map(function(l) { return data[l].out; }),
                backgroundColor: 'rgba(231, 74, 59, 0.8)'
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            scales: { y: { beginAtZero: true } }
        }
    });
}

function quickAdj(id) {
    document.getElementById('adj-id').value = id;
    $('#adjustModal').modal('show');
}


function adjustStock() {
    var data = {
        productId: parseInt(document.getElementById('adj-id').value),
        changeType: document.getElementById('adj-type').value,
        quantity: parseInt(document.getElementById('adj-qty').value),
        note: document.getElementById('adj-note').value
    };
    $.ajax({
        url: '/inventory-management/api/admin/inventory/manageInventory',
        type: 'POST',
        contentType: 'application/json',
        data: JSON.stringify(data),
        success: function(r) {
            showMsg('adjust-msg', 'Success! New stock: ' + r.resultingStock, 'success');
            setTimeout(function() {
                $('#adjustModal').modal('hide');
                loadProducts();
            }, 1500);
        },
        error: function(x) {
            showMsg('adjust-msg', 'Error: ' + (x.responseJSON ? x.responseJSON.message : 'Failed'), 'danger');
        }
    });
}

function addSupplier() {
    var data = {
        name: document.getElementById('sup-name').value,
        email: document.getElementById('sup-email').value,
        phone: document.getElementById('sup-phone').value,
        address: document.getElementById('sup-address').value
    };
    $.ajax({
        url: '/inventory-management/api/admin/suppliers',
        type: 'POST',
        contentType: 'application/json',
        data: JSON.stringify(data),
        success: function() {
            showMsg('sup-msg', 'Supplier added!', 'success');
            setTimeout(function() { $('#supplierModal').modal('hide'); }, 1500);
        },
        error: function(x) {
            showMsg('sup-msg', 'Error: ' + (x.responseJSON ? x.responseJSON.message : 'Failed'), 'danger');
        }
    });
}

function exportReport() {
    var text = 'INVENTORY REPORT\n\n';
    text += 'Total: ' + allProducts.length + '\n\n';
    allProducts.forEach(function(p) {
        text += p.id + ' | ' + p.name + ' | ' + p.sku + ' | Stock: ' + p.currentStock + '\n';
    });
    var blob = new Blob([text], {type: 'text/plain'});
    var a = document.createElement('a');
    a.href = URL.createObjectURL(blob);
    a.download = 'report-' + Date.now() + '.txt';
    a.click();
}

function showMsg(id, msg, type) {
    document.getElementById(id).innerHTML = '<div class="alert alert-' + type + '">' + msg + '</div>';
}

function safe(text) {
    if (!text) return '';
    var div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}

document.getElementById('search-product').addEventListener('keyup', function() {
    var term = this.value.toLowerCase();
    var filtered = term ? allProducts.filter(function(p) {
        return p.name.toLowerCase().includes(term) || p.sku.toLowerCase().includes(term);
    }) : allProducts;
    renderTable(filtered);
});
</script>

<%@ include file="/WEB-INF/views/fragments/footer.jsp" %>