<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add / Edit User</title>
</head>
<body>
<h2>${user.id == null ? 'Add User' : 'Edit User'}</h2>
<form action="/users/save" method="post">
    <input type="hidden" name="id" value="${user.id}"/>
    Username: <input type="text" name="username" value="${user.username}" required/><br/><br/>
    Email: <input type="email" name="email" value="${user.email}" required/><br/><br/>
    GitHub Link: <input type="text" name="github" value="${user.github}"/><br/><br/>
    <input type="submit" value="${user.id == null ? 'Add User' : 'Update User'}"/>
</form>
<br/>
<a href="/users/view">Back to User List</a>
</body>
</html>
