<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Management</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        table { width: 80%; border-collapse: collapse; margin: 20px 0; }
        th, td { padding: 12px; border: 1px solid #ddd; text-align: center; }
        th { background-color: #f2f2f2; }
        .btn { padding: 6px 12px; margin: 2px; cursor: pointer; text-decoration: none; }
        .btn-edit { background-color: #4CAF50; color: white; }
        .btn-save { background-color: #008CBA; color: white; }
        .btn-delete { background-color: #f44336; color: white; }
        input[type="text"], input[type="email"] { padding: 6px; margin: 5px; }
    </style>
</head>
<body>

<h2>User Management</h2>

<!-- User Add/Edit Form -->
	<form action="/save" method="post">
	    <input type="hidden" name="id" value="${userForm.id}">
	    Username: <input type="text" name="username" value="${userForm.username}" required>
	    Email: <input type="email" name="email" value="${userForm.email}" required>
	    Github: <input type="text" name="github" value="${userForm.github}" required>
	    <button type="submit" class="btn btn-save">Save</button>
	</form>

<!-- User List Table -->
<table>
    <thead>
        <tr>
            <th>ID</th>
            <th>Username</th>
            <th>Email</th>
            <th>Github</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="user" items="${users}">
            <tr>
                <td>${user.id}</td>
                <td>${user.username}</td>
                <td>${user.email}</td>
                <td>${user.github}</td>
                <td>
                    <a href="edit/${user.id}" class="btn btn-edit">Edit</a>
                    <a href="delete/${user.id}" class="btn btn-delete" onclick="return confirm('Are you sure to delete this user?');">Delete</a>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

</body>
</html>
