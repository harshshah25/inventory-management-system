<%--
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
<title>Reports & Analytics</title>
</head>
<body>
	<h2>Generate Reports</h2>
	<form method="post"
		action="${pageContext.request.contextPath}/admin/reports/generate">
		<label for="reportType">Select Report Type:</label> <select
			name="reportType" id="reportType">
			
			<c:forEach var="type" items="${reportTypes}">
				<option value="${type}"
					<c:if test="${type==selectedReport}">selected</c:if>>${type}</option>
			</c:forEach>
		</select> <label for="fromDate">From Date:</label> <input type="date"
			name="fromDate" /> <label for="toDate">To Date:</label> <input
			type="date" name="toDate" />
		<button type="submit">Generate</button>
	</form>

	<c:if test="${not empty reportData}">
		<h3>Report Results: ${selectedReport}</h3>
	<!--
		<table border="1">

			<thead>
				<tr>
					<c:forEach var="header" items="${reportData[0].headers}">
						<th>${header}</th>
					</c:forEach>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="row" items="${reportData}">
					<tr>
						<c:forEach var="val" items="${row.values}">
							<td>${val}</td>
						</c:forEach>
					</tr>
				</c:forEach>
			</tbody>
		</table>
-->
		<a
			href="${pageContext.request.contextPath}/admin/reports/download?reportType=${selectedReport}">Download
			CSV</a>
	</c:if>
</body>
</html>

--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js@3.9.1/dist/chart.min.js"></script>

<style>
    :root {
        --primary: #4e73df;
        --success: #1cc88a;
        --info: #36b9cc;
        --warning: #f6c23e;
        --danger: #e74a3b;
        --dark: #5a5c69;
        --light-bg: #f8f9fc;
        --border-color: #e3e6f0;
        --gradient-primary: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        --gradient-success: linear-gradient(135deg, #0ba360 0%, #3cba92 100%);
        --gradient-info: linear-gradient(135deg, #36b9cc 0%, #4e73df 100%);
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
        margin-bottom: 30px;
        padding-bottom: 15px;
        border-bottom: 2px solid var(--border-color);
    }

    .page-header h1 {
        margin: 0;
        font-size: 1.75rem;
        color: var(--dark);
        font-weight: 600;
        display: flex;
        align-items: center;
        gap: 15px;
    }

    .page-header h1 i {
        color: var(--primary);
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

    /* Report Type Cards */
    .report-types-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
        gap: 20px;
        margin-bottom: 30px;
    }

    .report-card {
        background: white;
        border-radius: 12px;
        padding: 25px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
        cursor: pointer;
        transition: all 0.3s;
        border: 2px solid transparent;
        position: relative;
        overflow: hidden;
    }

    .report-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 4px;
        background: var(--gradient-primary);
        opacity: 0;
        transition: opacity 0.3s;
    }

    .report-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
        border-color: var(--primary);
    }

    .report-card:hover::before {
        opacity: 1;
    }

    .report-card.active {
        border-color: var(--primary);
        background: linear-gradient(135deg, rgba(78, 115, 223, 0.05) 0%, rgba(78, 115, 223, 0.1) 100%);
    }

    .report-card.active::before {
        opacity: 1;
    }

    .report-card-icon {
        width: 60px;
        height: 60px;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.75rem;
        margin-bottom: 15px;
        background: var(--gradient-primary);
        color: white;
    }

    .report-card.inventory .report-card-icon {
        background: var(--gradient-success);
    }

    .report-card.sales .report-card-icon {
        background: var(--gradient-info);
    }

    .report-card.supplier .report-card-icon {
        background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
    }

    .report-card.lowstock .report-card-icon {
        background: linear-gradient(135deg, #ffd89b 0%, #f6c23e 100%);
    }

    .report-card h3 {
        margin: 0 0 8px 0;
        font-size: 1.125rem;
        color: var(--dark);
        font-weight: 600;
    }

    .report-card p {
        margin: 0;
        font-size: 0.875rem;
        color: #858796;
        line-height: 1.5;
    }

    /* Form Section */
    .form-card {
        background: white;
        border-radius: 12px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
        margin-bottom: 30px;
        overflow: hidden;
    }

    .form-header {
        padding: 20px 30px;
        background: var(--gradient-primary);
        color: white;
    }

    .form-header h5 {
        margin: 0;
        font-size: 1.25rem;
        font-weight: 600;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .form-body {
        padding: 30px;
    }

    .form-row {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 20px;
        margin-bottom: 25px;
    }

    .form-group {
        margin-bottom: 0;
    }

    .form-group label {
        display: block;
        font-size: 0.875rem;
        font-weight: 600;
        color: var(--dark);
        margin-bottom: 8px;
    }

    .form-control {
        width: 100%;
        padding: 12px 15px;
        border: 2px solid var(--border-color);
        border-radius: 8px;
        font-size: 0.875rem;
        transition: all 0.3s;
    }

    .form-control:focus {
        outline: none;
        border-color: var(--primary);
        box-shadow: 0 0 0 4px rgba(78, 115, 223, 0.1);
    }

    .btn {
        padding: 12px 30px;
        border: none;
        border-radius: 8px;
        font-size: 0.875rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s;
        display: inline-flex;
        align-items: center;
        gap: 10px;
    }

    .btn-primary {
        background: var(--gradient-primary);
        color: white;
    }

    .btn-primary:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 16px rgba(78, 115, 223, 0.3);
    }

    .btn-success {
        background: var(--gradient-success);
        color: white;
    }

    .btn-success:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 16px rgba(28, 200, 138, 0.3);
    }

    .btn-info {
        background: var(--gradient-info);
        color: white;
    }

    .btn-lg {
        padding: 15px 40px;
        font-size: 1rem;
    }

    /* Results Section */
    .results-card {
        background: white;
        border-radius: 12px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
        margin-bottom: 30px;
        display: none;
    }

    .results-card.show {
        display: block;
        animation: slideUp 0.4s ease-out;
    }

    @keyframes slideUp {
        from {
            opacity: 0;
            transform: translateY(20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .results-header {
        padding: 20px 30px;
        border-bottom: 2px solid var(--border-color);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .results-header h5 {
        margin: 0;
        font-size: 1.25rem;
        color: var(--dark);
        font-weight: 600;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .results-actions {
        display: flex;
        gap: 10px;
    }

    .results-body {
        padding: 30px;
    }

    /* Chart Container */
    .chart-container {
        position: relative;
        height: 350px;
        margin-bottom: 30px;
    }

    /* Table Styles */
    .table-container {
        overflow-x: auto;
        border-radius: 8px;
        border: 1px solid var(--border-color);
    }

    table {
        width: 100%;
        border-collapse: collapse;
    }

    thead th {
        background: linear-gradient(180deg, #f8f9fc 0%, #eaecf4 100%);
        padding: 15px;
        text-align: left;
        font-size: 0.8rem;
        font-weight: 700;
        color: var(--dark);
        text-transform: uppercase;
        letter-spacing: 0.5px;
        border-bottom: 2px solid var(--border-color);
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

    tbody tr:last-child td {
        border-bottom: none;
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

    .badge-info {
        background: rgba(54, 185, 204, 0.1);
        color: var(--info);
    }

    /* Summary Cards */
    .summary-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 20px;
        margin-bottom: 30px;
    }

    .summary-card {
        background: white;
        border-radius: 10px;
        padding: 20px;
        border-left: 4px solid var(--primary);
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.08);
    }

    .summary-card.success {
        border-left-color: var(--success);
    }

    .summary-card.warning {
        border-left-color: var(--warning);
    }

    .summary-card.danger {
        border-left-color: var(--danger);
    }

    .summary-label {
        font-size: 0.75rem;
        color: #858796;
        text-transform: uppercase;
        font-weight: 600;
        margin-bottom: 8px;
    }

    .summary-value {
        font-size: 1.75rem;
        font-weight: 700;
        color: var(--dark);
    }

    /* Empty State */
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

    /* Loading State */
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
        padding: 30px 50px;
        border-radius: 12px;
        text-align: center;
    }

    .loading-spinner i {
        font-size: 3rem;
        color: var(--primary);
        margin-bottom: 15px;
    }

    @media (max-width: 768px) {
        .report-types-grid {
            grid-template-columns: 1fr;
        }

        .form-row {
            grid-template-columns: 1fr;
        }

        .results-header {
            flex-direction: column;
            gap: 15px;
            align-items: flex-start;
        }

        .results-actions {
            width: 100%;
        }

        .btn {
            width: 100%;
            justify-content: center;
        }
    }
</style>

<div class="container-fluid">
    <!-- Page Header -->
    <div class="page-header">
        <div>
            <h1>
                <i class="fas fa-chart-line"></i>
                Reports & Analytics
            </h1>
            <div class="breadcrumb">
                <a href="<c:url value='/admin/dashboard'/>">Dashboard</a>
                <span>/</span>
                <span>Reports</span>
            </div>
        </div>
    </div>

    <!-- Report Type Selection -->
    <h4 style="margin-bottom: 20px; color: var(--dark); font-weight: 600;">
        <i class="fas fa-clipboard-list"></i> Select Report Type
    </h4>
    
    <div class="report-types-grid">
        <div class="report-card inventory" data-type="INVENTORY_SUMMARY" onclick="selectReport(this)">
            <div class="report-card-icon">
                <i class="fas fa-boxes"></i>
            </div>
            <h3>Inventory Summary</h3>
            <p>Complete overview of current stock levels, total value, and product distribution</p>
        </div>

        <div class="report-card sales" data-type="STOCK_MOVEMENT" onclick="selectReport(this)">
            <div class="report-card-icon">
                <i class="fas fa-exchange-alt"></i>
            </div>
            <h3>Stock Movement</h3>
            <p>Track all stock changes, additions, and reductions over time</p>
        </div>

        <div class="report-card supplier" data-type="SUPPLIER_PERFORMANCE" onclick="selectReport(this)">
            <div class="report-card-icon">
                <i class="fas fa-truck"></i>
            </div>
            <h3>Supplier Performance</h3>
            <p>Analyze supplier delivery times, product quality, and reliability</p>
        </div>

        <div class="report-card lowstock" data-type="LOW_STOCK_ALERT" onclick="selectReport(this)">
            <div class="report-card-icon">
                <i class="fas fa-exclamation-triangle"></i>
            </div>
            <h3>Low Stock Alert</h3>
            <p>Identify products that need immediate restocking</p>
        </div>
    </div>

    <!-- Report Configuration Form -->
    <div class="form-card" id="reportForm" style="display: none;">
        <div class="form-header">
            <h5>
                <i class="fas fa-sliders-h"></i>
                Configure Report Parameters
            </h5>
        </div>
        <div class="form-body">
            <form id="generateReportForm">
                <input type="hidden" id="reportType" name="reportType">
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="fromDate">
                            <i class="fas fa-calendar-alt"></i> From Date
                        </label>
                        <input type="date" id="fromDate" name="fromDate" class="form-control" required>
                    </div>

                    <div class="form-group">
                        <label for="toDate">
                            <i class="fas fa-calendar-alt"></i> To Date
                        </label>
                        <input type="date" id="toDate" name="toDate" class="form-control" required>
                    </div>

                    <div class="form-group" id="supplierFilter" style="display: none;">
                        <label for="supplierId">
                            <i class="fas fa-filter"></i> Filter by Supplier
                        </label>
                        <select id="supplierId" name="supplierId" class="form-control">
                            <option value="">All Suppliers</option>
                        </select>
                    </div>
                </div>

                <div style="text-align: center; margin-top: 20px;">
                    <button type="submit" class="btn btn-primary btn-lg">
                        <i class="fas fa-chart-bar"></i>
                        Generate Report
                    </button>
                </div>
            </form>
        </div>
    </div>

    <!-- Results Section -->
    <div class="results-card" id="resultsCard">
        <div class="results-header">
            <h5>
                <i class="fas fa-file-alt"></i>
                <span id="reportTitle">Report Results</span>
            </h5>
            <div class="results-actions">
                <button class="btn btn-success" onclick="downloadReport('CSV')">
                    <i class="fas fa-file-csv"></i> Export CSV
                </button>
                <button class="btn btn-info" onclick="downloadReport('PDF')">
                    <i class="fas fa-file-pdf"></i> Export PDF
                </button>
            </div>
        </div>
        <div class="results-body">
            <!-- Summary Cards -->
            <div class="summary-grid" id="summaryGrid"></div>

            <!-- Chart -->
            <div class="chart-container" id="chartContainer" style="display: none;">
                <canvas id="reportChart"></canvas>
            </div>

            <!-- Data Table -->
            <div class="table-container" id="tableContainer">
                <table id="reportTable">
                    <thead id="tableHead"></thead>
                    <tbody id="tableBody"></tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- Loading Overlay -->
<div class="loading-overlay" id="loadingOverlay">
    <div class="loading-spinner">
        <i class="fas fa-spinner fa-spin"></i>
        <p style="margin: 0; color: var(--dark); font-weight: 600;">Generating Report...</p>
    </div>
</div>

<script>
var selectedReportType = null;
var currentReportData = null;
var reportChart = null;

jQuery(document).ready(function() {
    loadSuppliers();
    setDefaultDates();
    setupFormHandler();
});

function setDefaultDates() {
    var today = new Date();
    var firstDay = new Date(today.getFullYear(), today.getMonth(), 1);
    
    document.getElementById('toDate').valueAsDate = today;
    document.getElementById('fromDate').valueAsDate = firstDay;
}

function loadSuppliers() {
    jQuery.ajax({
        url: '<c:url value="/api/suppliers"/>',
        type: 'GET',
        success: function(suppliers) {
            var select = document.getElementById('supplierId');
            suppliers.forEach(function(supplier) {
                var option = document.createElement('option');
                option.value = supplier.id;
                option.textContent = supplier.name;
                select.appendChild(option);
            });
        }
    });
}

function selectReport(element) {
    // Remove active class from all cards
    document.querySelectorAll('.report-card').forEach(function(card) {
        card.classList.remove('active');
    });
    
    // Add active class to selected card
    element.classList.add('active');
    
    // Get report type
    selectedReportType = element.getAttribute('data-type');
    document.getElementById('reportType').value = selectedReportType;
    
    // Show/hide supplier filter
    var supplierFilter = document.getElementById('supplierFilter');
    if (selectedReportType === 'SUPPLIER_PERFORMANCE') {
        supplierFilter.style.display = 'block';
    } else {
        supplierFilter.style.display = 'none';
    }
    
    // Show form
    document.getElementById('reportForm').style.display = 'block';
    
    // Scroll to form
    document.getElementById('reportForm').scrollIntoView({ behavior: 'smooth', block: 'nearest' });
}

function setupFormHandler() {
    document.getElementById('generateReportForm').addEventListener('submit', function(e) {
        e.preventDefault();
        generateReport();
    });
}

function generateReport() {
    var formData = {
        reportType: document.getElementById('reportType').value,
        fromDate: document.getElementById('fromDate').value,
        toDate: document.getElementById('toDate').value,
        supplierId: document.getElementById('supplierId').value || null
    };

    // Show loading
    document.getElementById('loadingOverlay').classList.add('show');

    jQuery.ajax({
        url: '<c:url value="/api/admin/reports/generate"/>',
        type: 'POST',
        contentType: 'application/json',
        data: JSON.stringify(formData),
        success: function(response) {
            currentReportData = response;
            displayResults(response);
            document.getElementById('loadingOverlay').classList.remove('show');
        },
        error: function(xhr) {
            document.getElementById('loadingOverlay').classList.remove('show');
            alert('Error generating report: ' + (xhr.responseJSON ? xhr.responseJSON.message : 'Unknown error'));
        }
    });
}

function displayResults(data) {
    var reportTitle = getReportTitle(data.reportType);
    document.getElementById('reportTitle').textContent = reportTitle;
    
    // Display summary
    displaySummary(data.summary);
    
    // Display chart
    if (data.chartData) {
        displayChart(data.chartData);
    }
    
    // Display table
    displayTable(data.headers, data.rows);
    
    // Show results card
    document.getElementById('resultsCard').classList.add('show');
    document.getElementById('resultsCard').scrollIntoView({ behavior: 'smooth', block: 'nearest' });
}

function displaySummary(summary) {
    var summaryGrid = document.getElementById('summaryGrid');
    summaryGrid.innerHTML = '';
    
    if (!summary || Object.keys(summary).length === 0) {
        summaryGrid.style.display = 'none';
        return;
    }
    
    summaryGrid.style.display = 'grid';
    
    Object.keys(summary).forEach(function(key) {
        var card = document.createElement('div');
        card.className = 'summary-card';
        card.innerHTML = '<div class="summary-label">' + formatLabel(key) + '</div>' +
                        '<div class="summary-value">' + formatValue(summary[key]) + '</div>';
        summaryGrid.appendChild(card);
    });
}

function displayChart(chartData) {
    var chartContainer = document.getElementById('chartContainer');
    chartContainer.style.display = 'block';
    
    var ctx = document.getElementById('reportChart').getContext('2d');
    
    if (reportChart) {
        reportChart.destroy();
    }
    
    reportChart = new Chart(ctx, {
        type: chartData.type || 'bar',
        data: chartData.data,
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    position: 'bottom'
                }
            },
            scales: {
                y: {
                    beginAtZero: true
                }
            }
        }
    });
}

function displayTable(headers, rows) {
    var tableHead = document.getElementById('tableHead');
    var tableBody = document.getElementById('tableBody');
    
    // Clear existing content
    tableHead.innerHTML = '';
    tableBody.innerHTML = '';
    
    if (!rows || rows.length === 0) {
        tableBody.innerHTML = '<tr><td colspan="' + (headers ? headers.length : 1) + '">' +
            '<div class="empty-state">' +
            '<i class="fas fa-inbox"></i>' +
            '<h4>No Data Available</h4>' +
            '<p>No records found for the selected date range</p>' +
            '</div></td></tr>';
        return;
    }
    
    // Create header
    var headerRow = document.createElement('tr');
    headers.forEach(function(header) {
        var th = document.createElement('th');
        th.textContent = header;
        headerRow.appendChild(th);
    });
    tableHead.appendChild(headerRow);
    
    // Create rows
    rows.forEach(function(row) {
        var tr = document.createElement('tr');
        row.forEach(function(cell) {
            var td = document.createElement('td');
            td.innerHTML = formatCell(cell);
            tr.appendChild(td);
        });
        tableBody.appendChild(tr);
    });
}

function getReportTitle(reportType) {
    var titles = {
        'INVENTORY_SUMMARY': 'Inventory Summary Report',
        'STOCK_MOVEMENT': 'Stock Movement Report',
        'SUPPLIER_PERFORMANCE': 'Supplier Performance Report',
        'LOW_STOCK_ALERT': 'Low Stock Alert Report'
    };
    return titles[reportType] || 'Report Results';
}

function formatLabel(key) {
    return key.replace(/_/g, ' ').replace(/\b\w/g, function(l) { return l.toUpperCase(); });
}

function formatValue(value) {
    if (typeof value === 'number') {
        if (value % 1 !== 0) {
            return '$' + value.toFixed(2);
        }
        return value.toLocaleString();
    }
    return value;
}

function formatCell(cell) {
    if (typeof cell === 'object' && cell !== null) {
        if (cell.type === 'badge') {
            return '<span class="badge badge-' + cell.class + '">' + cell.value + '</span>';
        }
    }
    return escapeHtml(String(cell));
}

function downloadReport(format) {
    if (!currentReportData) {
        alert('No report data to download');
        return;
    }
    
    var url = '<c:url value="/api/admin/reports/download"/>' +
              '?reportType=' + currentReportData.reportType +
              '&format=' + format +
              '&fromDate=' + document.getElementById('fromDate').value +
              '&toDate=' + document.getElementById('toDate').value;
    
    if (document.getElementById('supplierId').value) {
        url += '&supplierId=' + document.getElementById('supplierId').value;
    }
    
    window.location.href = url;
}

function escapeHtml(text) {
    if (!text) return '';
    var div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}
</script>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>