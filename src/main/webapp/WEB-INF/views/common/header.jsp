<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<nav style="background-color:#003366; color:white; padding:15px; display:flex; justify-content:space-between; align-items:center;">
    <div style="font-size:22px; font-weight:bold;">Inventory Management</div>
    <div>
        <c:choose>
            <c:when test="${sessionScope.role == 'ADMIN'}">
                <a href="${pageContext.request.contextPath}/admin/home" style="color:white; text-decoration:none; margin:0 15px;">Admin Home</a>
                <a href="${pageContext.request.contextPath}/logout" style="color:white; text-decoration:none; margin:0 15px;">Logout</a>
            </c:when>
            <c:when test="${sessionScope.role == 'SUPPLIER'}">
                <a href="${pageContext.request.contextPath}/supplier/home" style="color:white; text-decoration:none; margin:0 15px;">Supplier Home</a>
                <a href="${pageContext.request.contextPath}/logout" style="color:white; text-decoration:none; margin:0 15px;">Logout</a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/login" style="color:white; text-decoration:none; margin:0 15px;">Login</a>
            </c:otherwise>
        </c:choose>
    </div>
</nav>
