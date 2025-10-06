<%--
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<header class="header">
  <nav class="navbar">
    <div class="logo">Inventory Management System</div>
    <ul class="nav-links">
      <li><a href="<c:url value='/admin/adminHome' />">Admin Home</a></li>
      <li><a href="<c:url value='/supplier/supplierHome' />">Supplier Home</a></li>
      <li><a href="<c:url value='/logout' />">Logout</a></li>
    </ul>
  </nav>
</header>
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" href="<c:url value='/resources/css/home.css'/>" />
<header>
  <div class="container">
    <div class="logo">Inventory Management</div>
    <nav>
      <a href="<c:url value='/admin/adminHome'/>">Admin Home</a>
      <a href="<c:url value='/supplier/supplierHome'/>">Supplier Home</a>
      <a href="<c:url value='/auth/logout'/>" onclick="localStorage.removeItem('jwt');localStorage.removeItem('role');">Logout</a>
    </nav>
  </div>
</header>
