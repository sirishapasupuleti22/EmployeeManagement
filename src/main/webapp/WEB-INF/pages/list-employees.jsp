<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee List</title>

<style>
    body {
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
        background: linear-gradient(135deg, #43cea2, #185a9d);
        min-height: 100vh;
        text-align: center;
    }

    h2 {
        color: white;
        margin-top: 40px;
        font-size: 32px;
    }

    .top-bar {
        margin: 20px;
    }

    .btn {
        display: inline-block;
        padding: 10px 18px;
        margin: 10px;
        border-radius: 8px;
        text-decoration: none;
        font-weight: bold;
        color: white;
        transition: 0.3s;
    }

    .add-btn {
        background: #ff6b6b;
    }

    .add-btn:hover {
        background: #ff4757;
        transform: scale(1.05);
    }

    .table-container {
        width: 90%;
        margin: auto;
        background: white;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 10px 25px rgba(0,0,0,0.25);
    }

    table {
        width: 100%;
        border-collapse: collapse;
    }

    th {
        background: linear-gradient(to right, #36d1dc, #5b86e5);
        color: white;
        padding: 14px;
        font-size: 15px;
    }

    td {
        padding: 12px;
        border-bottom: 1px solid #eee;
        color: #333;
    }

    tr:hover {
        background: #f1f7ff;
        transition: 0.2s;
    }

    .action-btn {
        padding: 6px 12px;
        margin: 0 3px;
        border-radius: 6px;
        text-decoration: none;
        font-size: 13px;
        font-weight: bold;
        color: white;
        display: inline-block;
    }

    .edit {
        background: #007bff;
    }

    .edit:hover {
        background: #0056b3;
    }

    .delete {
        background: #dc3545;
    }

    .delete:hover {
        background: #b02a37;
    }
</style>

</head>

<body>

<h2>Employee List</h2>

<div class="top-bar">
    <a href="add" class="btn add-btn">+ Add New Employee</a>
</div>

<div class="table-container">

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Department</th>
        <th>Salary</th>
        <th>Designation</th>
        <th>Actions</th>
    </tr>

    <c:forEach var="e" items="${employees}">
    <tr>
        <td>${e.id}</td>
        <td>${e.name}</td>
        <td>${e.department}</td>
        <td>${e.salary}</td>
        <td>${e.designation}</td>
        <td>
            <a href="edit/${e.id}" class="action-btn edit">Edit</a>
            <a href="delete/${e.id}" class="action-btn delete"  onclick="return confirm('Are you sure you want to delete this employee?');">Delete</a>
        </td>
    </tr>
    </c:forEach>

</table>

</div>

</body>
</html>