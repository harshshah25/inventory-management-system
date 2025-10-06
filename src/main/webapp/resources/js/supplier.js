const token = localStorage.getItem('token'); // JWT token from login
const apiBase = '/inventory-management/api/supplier/products';
const productsTable = document.querySelector('#productsTable tbody');
const formElem = document.getElementById('productFormElem');
const productForm = document.getElementById('productForm');
const formTitle = document.getElementById('formTitle');

document.addEventListener('DOMContentLoaded', loadProducts);

function loadProducts() {
  fetch('/inventory-management/api/products', {
    headers: { Authorization: 'Bearer ' + token }
  })
  .then(res => res.json())
  .then(products => {
    productsTable.innerHTML = '';
    products.forEach(p => {
      const row = `
        <tr>
          <td>${p.name}</td>
          <td>${p.sku}</td>
          <td>${p.price}</td>
          <td>
            <button onclick="editProduct(${p.id})">Edit</button>
            <button onclick="deleteProduct(${p.id})">Delete</button>
          </td>
        </tr>`;
      productsTable.insertAdjacentHTML('beforeend', row);
    });
  })
  .catch(err => alert('Error loading products'));
}

function showAddProductForm() {
  formTitle.textContent = 'Add Product';
  formElem.reset();
  productForm.style.display = 'block';
}

formElem.addEventListener('submit', e => {
  e.preventDefault();
  const id = document.getElementById('productId').value;
  const payload = {
    name: document.getElementById('name').value,
    sku: document.getElementById('sku').value,
    price: parseFloat(document.getElementById('price').value)
  };

  const method = id ? 'PUT' : 'POST';
  const url = id ? `${apiBase}/${id}` : apiBase;

  fetch(url, {
    method,
    headers: {
      'Content-Type': 'application/json',
      Authorization: 'Bearer ' + token
    },
    body: JSON.stringify(payload)
  })
  .then(res => {
    if (!res.ok) throw new Error('Failed');
    alert('Product saved successfully');
    productForm.style.display = 'none';
    loadProducts();
  })
  .catch(err => alert('Error saving product'));
});

function editProduct(id) {
  fetch(`/inventory-management/api/products/${id}`, {
    headers: { Authorization: 'Bearer ' + token }
  })
  .then(res => res.json())
  .then(p => {
    document.getElementById('productId').value = p.id;
    document.getElementById('name').value = p.name;
    document.getElementById('sku').value = p.sku;
    document.getElementById('price').value = p.price;
    formTitle.textContent = 'Edit Product';
    productForm.style.display = 'block';
  });
}

function deleteProduct(id) {
  if (!confirm('Delete this product?')) return;
  fetch(`/inventory-management/api/admin/products/${id}`, {
    method: 'DELETE',
    headers: { Authorization: 'Bearer ' + token }
  })
  .then(res => {
    if (!res.ok) throw new Error('Failed');
    alert('Deleted successfully');
    loadProducts();
  })
  .catch(err => alert('Error deleting product'));
}
