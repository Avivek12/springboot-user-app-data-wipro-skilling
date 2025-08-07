<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit User</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .form-container { width: 50%; margin: auto; }
        input[type="text"], input[type="email"] {
            width: 100%; padding: 10px; margin: 8px 0;
            box-sizing: border-box;
        }
        .btn-save { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; cursor: pointer; }
        .btn-save:hover { background-color: #45a049; }
    </style>
</head>
<body>

<h2>Edit User</h2>

<div class="form-container">
    <form action="${pageContext.request.contextPath}/saveUser" method="post">
        <input type="hidden" name="id" value="${user.id}">
        Username: <input type="text" name="username" value="${user.username}" required>
        Email: <input type="email" name="email" value="${user.email}" required>
        Github: <input type="text" name="github" value="${user.github}" required>
        <button type="submit" class="btn-save">Update</button>
    </form>
</div>

</body>
</html>
