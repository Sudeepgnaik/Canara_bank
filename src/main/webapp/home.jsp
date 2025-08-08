<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>
<%
    String name = (String) session.getAttribute("name");
    long account=(long)session.getAttribute("account");
    if (name == null) {
        response.sendRedirect("login.html");
        return;
    }
%>

        
        
       
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Banking Dashboard</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Segoe UI', sans-serif;
    }

    body {
      display: flex;
      height: 100vh;
      background-color: #f4f6f8;
      color: #333;
    }

    .sidebar {
      width: 250px;
      background-color: #004080;
      padding: 20px;
      color: white;
    }

    .sidebar h2 {
      margin-bottom: 30px;
      font-size: 24px;
    }

    .sidebar a {
      display: block;
      color: white;
      text-decoration: none;
      padding: 10px 0;
      margin: 5px 0;
      border-radius: 4px;
    }

    .sidebar a:hover {
      background-color: #0059b3;
    }

    .main {
      flex: 1;
      padding: 30px;
    }

    .header {
      margin-bottom: 30px;
    }

    .header h1 {
      font-size: 28px;
      margin-bottom: 10px;
    }

    .account-info {
      background-color: white;
      padding: 20px;
      border-radius: 8px;
      box-shadow: 0 1px 4px rgba(0,0,0,0.1);
      margin-bottom: 20px;
    }

    .account-info p {
      font-size: 18px;
      margin-bottom: 10px;
    }

    .cards {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 20px;
    }

    .card {
      background-color: white;
      padding: 20px;
      border-radius: 8px;
      box-shadow: 0 1px 4px rgba(0,0,0,0.1);
    }

    .card h3 {
      margin-bottom: 10px;
      font-size: 20px;
      color: #004080;
    }

    .card p {
      font-size: 16px;
      color: #555;
    }
  </style>
</head>
<body>

  <div class="sidebar">
    <h2>
        Canara Bank <img src="https://www.equitybulls.com/equitybullsadmin/uploads/Canara%20Bank%20Limited%20Logo.jpg" class="logo" height="60px" width="60" alt="Logo"></h2>
    <a href="#">Dashboard</a>
    <a href="frofile.jsp">Profile</a>
    <a href="#">Accounts</a>
    <a href="#">Transfer</a>
    <a href="#">Transactions</a>
    <a href="#">Settings</a>
  </div>

  <div class="main">
    <div class="header">
      <h1>Welcome, <%= name %></h1>
      <p>Your personal banking dashboard</p>
    </div>

    <div class="account-info">
      <p><strong>Account Number:</strong> <%= account %></p>
      
    </div>

    <div class="cards">
      <div class="card">
        <h3>Recent Transfers</h3>
        <p><a href="#">View</a></p>
        </div>

      <div class="card">
        <h3>Last 3 Transactions</h3>
        <p><a href="#">View</a></p>
      </div>

      <div class="card">
        <h3>Debit/Credit cards</h3>
        <p><a href="#">View</a></p>

      </div>
    </div>
  </div>
     
</body>
</html>
        