const adminToken = localStorage.getItem('token');

document.addEventListener('DOMContentLoaded', () => {
  loadProducts();
  loadSuppliers();
});

function loadProducts() {
  fetch('/inventory-management/api/products', {
    headers: { Authorization: 'Bearer ' + adminToken }
  })
  .then(res => res.json())
  .then(data => {
    const tbody = document.querySelector('#adminProductsTable tbody');
    tbody.innerHTML = '';
    data.forEach(p => {
      tbody.innerHTML += `
        <tr>
          <td>${p.name}</td><td>${p.sku}</td><td>${p.price}</td><td>${p.stock}</td>
          <td>
            <button onclick="deleteProduct(${p.id})">Delete</button>
          </td>
        </tr>`;
    });
  });
}

function deleteProduct(id) {
  if (!confirm('Delete product?')) return;
  fetch(`/inventory-management/api/admin/products/${id}`, {
    method: 'DELETE',
    headers: { Authorization: 'Bearer ' + adminToken }
  })
  .then(res => {
    if (!res.ok) throw new Error();
    alert('Deleted successfully');
    loadProducts();
  })
  .catch(() => alert('Failed to delete'));
}

function adjustInventory() {
  const qty = parseInt(document.getElementById('adjustQty').value);
  if (isNaN(qty)) return alert('Enter valid quantity');
  const payload = { productId: 1, quantityChange: qty }; // Example productId

  fetch('/inventory-management/api/admin/inventory/adjust', {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      Authorization: 'Bearer ' + adminToken
    },
    body: JSON.stringify(payload)
  })
  .then(res => res.ok ? alert('Inventory updated') : alert('Error updating'))
  .catch(() => alert('Error updating inventory'));
}

function loadSuppliers() {
  fetch('/inventory-management/api/suppliers', {
    headers: { Authorization: 'Bearer ' + adminToken }
  })
  .then(res => res.json())
  .then(data => {
    const tbody = document.querySelector('#suppliersTable tbody');
    tbody.innerHTML = '';
    data.forEach(s => {
      tbody.innerHTML += `
        <tr><td>${s.name}</td><td>${s.email}</td>
        <td><button>Edit</button></td></tr>`;
    });
  });
}
