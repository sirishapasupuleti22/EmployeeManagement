<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<title>Home</title>

<style>
body {
    margin: 0;
    font-family: Arial;
    background: linear-gradient(to right, #4facfe, #00f2fe);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.card {
    background: white;
    padding: 40px;
    border-radius: 15px;
    width: 350px;
    text-align: center;
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
}

.btn {
    display: block;
    padding: 12px;
    margin: 12px 0;
    text-decoration: none;
    border-radius: 8px;
    color: white;
    font-weight: bold;
}

.view { background: #28a745; }
.add { background: #007bff; }

.btn:hover {
    transform: scale(1.05);
}
</style>

</head>

<body>

<div class="card">
    <h2>Employee Management</h2>

    <a href="list" class="btn view">View Employees</a>
    <a href="add" class="btn add">Add Employee</a>
</div>

</body>
</html>