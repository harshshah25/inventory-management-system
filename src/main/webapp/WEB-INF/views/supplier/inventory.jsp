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
    }

    .top-bar {
        background: white;
        padding: 20px 30px;
        border-bottom: 1px solid var(--border);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .content-area {
        padding: 30px;
    }

    .inventory-table {
        width: 100%;
        border-collapse: collapse;
        background: white;
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 2px 8px rgba(0,0,0,0.08);
    }

    th, td {
        padding: 15px;
        text-align: left;
        border-bottom: 1px solid #E0E0E0;
    }

    th {
        background: var(--light-bg);
        font-weight: 600;
        font-size: 0.9rem;
    }

    .filter-bar {
        background: white;
        padding: 20px;
        border-radius: 10px;
        margin-bottom: 20px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        display: flex;
        justify-content: flex-start;
        gap: 15px;
    }

    select {
        padding: 10px;
        border-radius: 8px;
        border: 1px solid var(--border);
    }
</style>

<div class="sidebar">
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/products'"><i class="fas fa-box"></i></div>
    <div class="sidebar-icon active"><i class="fas fa-chart-line"></i></div>
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/profile'"><i class="fas fa-user-cog"></i></div>
    <div class="sidebar-icon" onclick="window.location.href='/inventory-management/supplier/home'" style="margin-top: auto;"><i class="fas fa-home"></i></div>
</div>

<div class="main-container">
    <div class="top-bar">
        <h1>Inventory Overview</h1>
    </div>

    <div class="content-area">
        <div class="filter-bar">
            <label>Filter by Change Type:</label>
            <select id="change-filter">
                <option value="">All</option>
                <option value="ADD">Added</option>
                <option value="REMOVE">Removed</option>
                <option value="ADJUST">Adjusted</option>
            </select>
        </div>

        <table class="inventory-table" id="inventory-table">
            <thead>
                <tr>
                    <th>Product ID</th>
                    <th>Product Name</th>
                    <th>SKU</th>
                    <th>Current Stock</th>
                    <th>Change Type</th>
                    <th>Quantity</th>
                    <th>Note</th>
                    <th>Created At</th>
                </tr>
            </thead>
            <tbody>
                <tr><td colspan="9" style="text-align:center;">Loading...</td></tr>
            </tbody>
        </table>
    </div>
</div>

<script>
$(document).ready(function() {
    loadInventory();

    $('#change-filter').change(function() {
        filterInventory();
    });
});

let inventoryData = [];

function loadInventory() {
    const jwtToken = localStorage.getItem('jwtToken'); // get JWT from localStorage

    $.ajax({
        url: '/inventory-management/api/supplier/inventory',
        method: 'GET',
        headers: {
            'Authorization': 'Bearer ' + jwtToken  // attach token
        },
        success: function(data) {
            inventoryData = data;
            renderInventory(data);
        },
        error: function() {
            $('#inventory-table tbody').html('<tr><td colspan="9" style="text-align:center;color:red;">Error loading inventory</td></tr>');
        }
    });
}

function renderInventory(data) {
    const tbody = $('#inventory-table tbody');
    tbody.empty();

    if (data.length === 0) {
        tbody.html('<tr><td colspan="9" style="text-align:center;">No records found</td></tr>');
        return;
    }

    data.forEach(i => {
        const row = `<tr>
            <td>${i.productId}</td>
            <td>${i.productName}</td>
            <td>${i.sku}</td>
            <td>${i.currentStock}</td>
            <td>${i.changeType}</td>
            <td>${i.quantity}</td>
            <td>${i.note || '-'}</td>
            <td>${i.createdAt || '-'}</td>
        </tr>`;
        tbody.append(row);
    });
}

function filterInventory() {
    const filter = $('#change-filter').val();
    let filtered = inventoryData;

    if (filter) {
        filtered = inventoryData.filter(i => i.changeType === filter);
    }

    renderInventory(filtered);
}
</script>