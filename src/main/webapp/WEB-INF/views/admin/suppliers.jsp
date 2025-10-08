<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<meta name="_csrf" content="${_csrf.token}"/>
<meta name="_csrf_header" content="${_csrf.headerName}"/>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
  body { background: linear-gradient(180deg,#fff6f8,#ffffff); font-family: Inter, system-ui; }
  .page { max-width: 1100px; margin: 36px auto; }
  .brand { color:#4e73df; font-weight:700; }
  .card-hero { background: linear-gradient(90deg,#f9f2ff,#ffeef7); border-radius:12px; padding:18px; }
  .btn-primary { background:#d63384; border-color:#d63384; }
</style>

<div class="page">
  <div class="card card-hero mb-4">
    <div class="d-flex justify-content-between align-items-center">
      <div>
        <h2 class="brand">Supplier Management</h2>
        <p class="mb-0">Create, list and update suppliers.</p>
      </div>
      <div>
        <a href="/inventory-management/admin/home" class="btn btn-light">Back</a>
      </div>
    </div>
  </div>

  <div class="row g-4">
    <div class="col-md-4">
      <div class="card p-3">
        <h5>Add New Supplier</h5>
        <div id="sup-msg"></div>

        <div class="mb-2">
          <label class="form-label">Name</label>
          <input id="sup-name" class="form-control" />
        </div>
        <div class="mb-2">
          <label class="form-label">Company Name</label>
          <textarea id="sup-companyNname" class="form-control" rows="1"></textarea>
        </div>
        <div class="mb-2">
          <label class="form-label">Email</label>
          <input id="sup-email" class="form-control" />
        </div>
        <div class="mb-2">
          <label class="form-label">Phone</label>
          <input id="sup-phone" class="form-control" />
        </div>
        <div class="mb-2">
          <label class="form-label">Address</label>
          <textarea id="sup-address" class="form-control" rows="3"></textarea>
        </div>


        <div class="d-flex gap-2">
          <button id="supAdd" class="btn btn-primary">Add Supplier</button>
          <button id="supClear" class="btn btn-outline-secondary">Clear</button>
        </div>
      </div>
    </div>

    <div class="col-md-8">
      <div class="card p-3">
        <div class="d-flex justify-content-between align-items-center mb-2">
          <h5>Supplier List</h5>
          <div>
            <input id="supplierSearch" class="form-control form-control-sm" placeholder="Search by name/email" style="width:260px;display:inline-block;" />
            <button id="refreshSuppliers" class="btn btn-sm btn-outline-secondary ms-2">Refresh</button>
          </div>
        </div>

        <div class="table-responsive" style="max-height:470px; overflow:auto">
          <table class="table table-hover">
            <thead>
              <tr><th>ID</th><th>Name</th><th>Company Name</th><th>Email</th><th>Phone</th><th>Address</th><th>Actions</th></tr>
            </thead>
            <tbody id="supplierTable">
              <!-- filled by JS -->
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- edit modal -->
<div class="modal fade" id="editSupModal" tabindex="-1">
  <div class="modal-dialog">
    <div class="modal-content p-3">
      <h5>Edit Supplier</h5>
      <input type="hidden" id="edit-id"/>
      <div class="mb-2"><label>Name</label><input id="edit-name" class="form-control"/></div>
      <div class="mb-2"><label>Company Name</label><input id="edit-companyName" class="form-control"/></div>
      <div class="mb-2"><label>Email</label><input id="edit-email" class="form-control"/></div>
      <div class="mb-2"><label>Phone</label><input id="edit-phone" class="form-control"/></div>
      <div class="mb-2"><label>Address</label><textarea id="edit-address" class="form-control"></textarea></div>
      
      <div class="d-flex gap-2 mt-2 justify-content-end">
        <button class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
        <button id="saveEdit" class="btn btn-primary">Save</button>
      </div>
    </div>
  </div>
</div>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
  const csrfToken = document.querySelector('meta[name="_csrf"]') ? document.querySelector('meta[name="_csrf"]').content : null;
  const csrfHeader = document.querySelector('meta[name="_csrf_header"]') ? document.querySelector('meta[name="_csrf_header"]').content : null;
  if (csrfToken && csrfHeader) {
    $.ajaxSetup({ beforeSend: function(xhr){ xhr.setRequestHeader(csrfHeader, csrfToken); } });
  }

  function showSupMsg(msg, type) {
    $('#sup-msg').html('<div class="alert alert-' + (type || 'success') + '">' + msg + '</div>');
  }

  function clearSupForm() {
    $('#sup-name').val(''); $('#sup-email').val(''); $('#sup-phone').val(''); $('#sup-address').val('');
    $('#sup-msg').html('');
  }

  function loadSuppliers() {
    $.get('/inventory-management/api/suppliers')
      .done(function(list){
        if(!list || list.length === 0) {
          $('#supplierTable').html('<tr><td colspan="6" class="text-muted">No suppliers found.</td></tr>');
          return;
        }
        let html = '';
        list.forEach(function(s){
          html += '<tr>'+
            '<td>'+ s.id +'</td>'+
            '<td>'+ escapeHtml(s.name) +'</td>'+
            '<td>'+ escapeHtml(s.companyName) +'</td>'+            
            '<td>'+ escapeHtml(s.email) +'</td>'+
            '<td>'+ escapeHtml(s.phone) +'</td>'+
            '<td>'+ escapeHtml(s.address) +'</td>'+
            '<td><button class="btn btn-sm btn-outline-primary me-1" onclick="openEdit('+ s.id +')">Edit</button>'+
              '<button class="btn btn-sm btn-outline-danger" onclick="deleteSupplier('+ s.id +')">Delete</button></td>'+
            '</tr>';
        });
        $('#supplierTable').html(html);
      }).fail(function(xhr){
        $('#supplierTable').html('<tr><td colspan="6" class="text-danger">Failed to load: '+ (xhr.responseText||xhr.status) +'</td></tr>');
      });
  }

  $('#supAdd').on('click', function(){
    const data = {
      name: $('#sup-name').val(),
      companyName: $('#sup-name').val(),
      email: $('#sup-email').val(),
      phone: $('#sup-phone').val(),
      address: $('#sup-address').val()
    };
    if(!data.name) { showSupMsg('Name is required','danger'); return; }

    $.ajax({
      url: '/inventory-management/api/admin/suppliers',
      method: 'POST',
      contentType: 'application/json',
      data: JSON.stringify(data),
      success: function(res) {
        showSupMsg('Supplier added', 'success');
        clearSupForm();
        loadSuppliers();
      },
      error: function(xhr) {
        showSupMsg('Error: ' + (xhr.responseJSON && xhr.responseJSON.message ? xhr.responseJSON.message : (xhr.responseText||'Failed')), 'danger');
      }
    });
  });

  $('#supClear').on('click', clearSupForm);
  $('#refreshSuppliers').on('click', loadSuppliers);

  // delete
  function deleteSupplier(id) {
    if(!confirm('Delete supplier #' + id + '?')) return;
    $.ajax({
      url: '/inventory-management/api/admin/suppliers/' + id,
      method: 'DELETE'
    }).done(function(){ loadSuppliers(); }).fail(function(xhr){ alert('Delete failed: ' + (xhr.responseText||xhr.status)); });
  }

  // edit
  function openEdit(id) {
    $.get('/inventory-management/api/suppliers/' + id)
      .done(function(s) {
        $('#edit-id').val(s.id);
        $('#edit-name').val(s.name);
        $('#edit-companyName').val(s.companyName);        
        $('#edit-email').val(s.email);
        $('#edit-phone').val(s.phone);
        $('#edit-address').val(s.address);
        var modal = new bootstrap.Modal(document.getElementById('editSupModal'));
        modal.show();
      }).fail(function(xhr){ alert('Failed to fetch: ' + (xhr.responseText||xhr.status)); });
  }

  $('#saveEdit').on('click', function(){
    const id = $('#edit-id').val();
    const data = {
      name: $('#edit-name').val(),
      companyName: $('#edit-companyName').val(),      
      email: $('#edit-email').val(),
      phone: $('#edit-phone').val(),
      address: $('#edit-address').val()
    };
    $.ajax({
      url: '/inventory-management/api/admin/suppliers/' + id,
      method: 'PUT',
      contentType: 'application/json',
      data: JSON.stringify(data),
      success: function(){ loadSuppliers(); $('#editSupModal').modal('hide'); }
    }).fail(function(xhr){ alert('Update failed: ' + (xhr.responseText||xhr.status)); });
  });

  function escapeHtml(s){ return $('<div/>').text(s||'').html(); }

  // initial load
  $(document).ready(function(){ loadSuppliers(); $('#supplierSearch').on('keyup', function(){ const q = $(this).val().toLowerCase(); $('#supplierTable tr').each(function(){ const text = $(this).text().toLowerCase(); $(this).toggle(text.indexOf(q) !== -1); }); }); });
</script>

<%@ include file="/WEB-INF/views/fragments/footer.jsp" %>
