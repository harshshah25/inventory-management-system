<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Profile Settings</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <style>
        body { background-color: #f8f9fa; }
        .card { max-width: 700px; margin: 60px auto; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        .card-header { background-color: #0d6efd; color: white; font-size: 1.25rem; font-weight: 600; }
        .form-control[readonly] { background-color: #e9ecef; }
        .btn-primary { border-radius: 8px; }
    </style>
</head>
<body>

<div class="container">
    <div class="card">
        <div class="card-header text-center">
            Profile Settings
        </div>
        <div class="card-body">
            <form:form modelAttribute="user" method="post" action="${pageContext.request.contextPath}/admin/profile/update">
                <form:hidden path="id"/>

                <div class="mb-3">
                    <label class="form-label">Username</label>
                    <form:input path="username" cssClass="form-control" readonly="true"/>
                </div>

                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <form:input path="email" cssClass="form-control"/>
                </div>

                <div class="mb-3">
                    <label class="form-label">Role</label>
                    <form:input path="role" cssClass="form-control" readonly="true"/>
                </div>

                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <form:password path="password" cssClass="form-control" placeholder="Enter new password"/>
                    <div class="form-text">Leave blank if you don’t want to change the password.</div>
                </div>

                <div class="text-center mt-4">
                    <button type="submit" class="btn btn-primary px-4">Update Profile</button>
                    <a href="${pageContext.request.contextPath}/admin/adminHome" class="btn btn-secondary ms-2">Cancel</a>
                </div>
            </form:form>
        </div>
    </div>
</div>

</body>
</html>
