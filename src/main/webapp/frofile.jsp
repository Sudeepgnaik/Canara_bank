<%@ page import="java.sql.*, javax.sql.*, java.io.*" %>
<%
    String email = (String) session.getAttribute("email"); // or "name"/"id"
    if (email == null) {
        response.sendRedirect("login.html");
        return;
    }

    String name = "", account = "", dob = "", phone = "", photoPath = "default.jpg";
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/canara", "root", "761910");
        PreparedStatement ps = conn.prepareStatement("SELECT * FROM signup WHERE email = ?");
        ps.setString(1, email);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            name = rs.getString("name");
            account = rs.getString("account");
            dob = rs.getString("dob");
            phone = rs.getString("phone");
            String photo = rs.getString("photo");
            if (photo != null && !photo.isEmpty()) {
                photoPath = photo;
            }
        }
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>User Profile</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f4f6f8;
            padding: 40px;
        }
        .profile-card {
            max-width: 600px;
            background: white;
            margin: auto;
            padding: 30px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        img {
            border-radius: 50%;
            height: 150px;
            width: 150px;
            object-fit: cover;
            border: 4px solid #004080;
            margin-bottom: 20px;
        }
        input[type="file"] {
            margin-top: 15px;
        }
        button {
            background-color: #004080;
            color: white;
            border: none;
            padding: 10px 20px;
            margin-top: 15px;
            cursor: pointer;
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <div class="profile-card">
        <img src="uploads/<%= photoPath %>" alt="Profile Photo">
        <h2><%= name %></h2>
        <p><strong>Account:</strong> <%= account %></p>
        <p><strong>DOB:</strong> <%= dob %></p>
        <p><strong>Phone:</strong> <%= phone %></p>
        <p><strong>Email:</strong> <%= email %></p>

        <form action="uploadPhoto" method="post" enctype="multipart/form-data">
            <input type="file" name="photo" required><br>
            <button type="submit">Upload Photo</button>
        </form>
    </div>
</body>
</html>
