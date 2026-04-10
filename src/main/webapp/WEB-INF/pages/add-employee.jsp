<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Employee</title>

<style>
    body {
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        background: linear-gradient(135deg, #ff7e5f, #feb47b);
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
        border-color: #ff7e5f;
        box-shadow: 0 0 5px rgba(255, 126, 95, 0.5);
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

    .save-btn {
        background: linear-gradient(to right, #36d1dc, #5b86e5);
        color: white;
    }

    .save-btn:hover {
        transform: scale(1.05);
        opacity: 0.9;
    }

    .back-btn {
        background: #6c757d;
        color: white;
        margin-top: 10px;
        text-decoration: none;
        display: block;
        padding: 12px;
        border-radius: 8px;
        font-weight: bold;
    }

    .back-btn:hover {
        transform: scale(1.05);
        opacity: 0.9;
    }
</style>

</head>

<body>

  <div class="card">
    <h2>Add Employee</h2>

       <form action="save" method="post">
      
        <label>Name</label>
        <input type="text" name="name" required>

        <label>Department</label>
        <input type="text" name="department" required>

        <label>Salary</label>
        <input type="text" name="salary">

        <label>Designation</label>
        <input type="text" name="designation" required>

        <input type="submit" value="Save Employee" class="btn save-btn">

    </form>

    <!-- Back to list -->
    <a href="list" class="back-btn">Back to Employee List</a>
</div>

</body>
</html>