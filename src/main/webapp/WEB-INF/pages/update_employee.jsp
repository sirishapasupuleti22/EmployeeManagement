<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Employee</title>

<style>
    body {
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        background: linear-gradient(135deg, #74ebd5, #ACB6E5);
    }

    .card {
        width: 380px;
        background: white;
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 12px 25px rgba(0,0,0,0.25);
        text-align: center;
    }

    h2 {
        margin-bottom: 20px;
        color: #333;
    }

    label {
        display: block;
        text-align: left;
        margin-top: 12px;
        font-weight: bold;
        color: #444;
    }

    input[type="text"] {
        width: 100%;
        padding: 10px;
        margin-top: 5px;
        border: 1px solid #ccc;
        border-radius: 8px;
        outline: none;
        transition: 0.3s;
    }

    input[type="text"]:focus {
        border-color: #4CAF50;
        box-shadow: 0 0 5px rgba(76,175,80,0.3);
    }

    input[readonly] {
        background: #f3f3f3;
        cursor: not-allowed;
    }

    .btn {
        width: 100%;
        padding: 12px;
        margin-top: 18px;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        transition: 0.3s;
    }

    .update-btn {
        background: linear-gradient(to right, #4CAF50, #2E7D32);
        color: white;
    }

    .update-btn:hover {
        transform: scale(1.05);
        opacity: 0.9;
    }

    .back-btn {
        display: block;
        margin-top: 10px;
        padding: 12px;
        background: #6c757d;
        color: white;
        text-decoration: none;
        border-radius: 8px;
        font-weight: bold;
        transition: 0.3s;
    }

    .back-btn:hover {
        transform: scale(1.05);
        opacity: 0.9;
    }
</style>

</head>

<body>

<div class="card">

    <h2>Update Employee</h2>

    <form action="/employee/update" method="post">

        <label>ID</label>
        <input type="text" name="id" value="${emp.id}" readonly />

        <label>Name</label>
        <input type="text" name="name" value="${emp.name}" required />

        <label>Department</label>
        <input type="text" name="department" value="${emp.department}" required />

        <label>Salary</label>
        <input type="text" name="salary" value="${emp.salary}" required />

        <label>Designation</label>
        <input type="text" name="designation" value="${emp.designation}" required />

        <input type="submit" value="Update Employee" class="btn update-btn"/>

    </form>

    <!-- Back to list -->
    <a href="/employee/list" class="back-btn">Back to Employee List</a>

</div>

</body>
</html>