// ==========================
// index.jsp
// ==========================
<!DOCTYPE html>
<html>
<head>
    <title>Home</title>
</head>
<body>
<h2>Registration & Login System</h2>
<a href="register.jsp">Register</a>
<br><br>
<a href="login.jsp">Login</a>
</body>
</html>


// ==========================
// register.jsp
// ==========================
<%@page import="java.sql.*"%>
<%@page import="db.DBConnection"%>
<%
String msg = "";
if(request.getParameter("register") != null)
{
    try
    {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        Connection con = DBConnection.getConnection();

        if(con == null)
        {
            msg = "Database Connection Failed!";
        }
        else
        {
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO users(username,password) VALUES(?,?)"
            );

            ps.setString(1, username);
            ps.setString(2, password);

            int i = ps.executeUpdate();

            if(i > 0)
                msg = "Registration Successful!";
            else
                msg = "Registration Failed";

            ps.close();
            con.close();
        }
    }
    catch(Exception e)
    {
        msg = e.getMessage();
    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
</head>
<body>
<h2>User Registration</h2>

<form method="post">
    Username
    <input type="text" name="username" required> <br><br>

    Password
    <input type="password" name="password" required> <br><br>

    <input type="submit" name="register" value="Register">
</form>

<br>
<%=msg%>
<br><br>

<a href="login.jsp">Go to Login</a>
</body>
</html>


// ==========================
// login.jsp
// ==========================
<%@page import="java.sql.*"%>
<%@page import="db.DBConnection"%>
<%
if(request.getParameter("login") != null)
{
    try
    {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        Connection con = DBConnection.getConnection();

        if(con != null)
        {
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM users WHERE username=? AND password=?"
            );

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if(rs.next())
            {
                session.setAttribute("user", username);
                response.sendRedirect("success.jsp");
            }
            else
            {
                response.sendRedirect("error.jsp");
            }

            rs.close();
            ps.close();
            con.close();
        }
        else
        {
            out.println("Database Connection Failed!");
        }
    }
    catch(Exception e)
    {
        out.println(e);
    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
</head>
<body>
<h2>User Login</h2>

<form method="post">
    Username
    <input type="text" name="username" required> <br><br>

    Password
    <input type="password" name="password" required> <br><br>

    <input type="submit" name="login" value="Login">
</form>

</body>
</html>


// ==========================
// success.jsp
// ==========================
<%
String user = (String)session.getAttribute("user");

if(user == null)
{
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Success</title>
</head>
<body>
<h1>Login Successful</h1>
<h2>Welcome <%=user%></h2>
</body>
</html>


// ==========================
// error.jsp
// ==========================
<!DOCTYPE html>
<html>
<head>
    <title>Error</title>
</head>
<body>
<h2>Invalid Username or Password</h2>
<a href="login.jsp">Try Again</a>
</body>
</html>


// ==========================
// DBConnection.java
// ==========================
package db;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    public static Connection getConnection() {
        Connection con = null;

        try {
            // Load MySQL Driver
            Class.forName("com.mysql.jdbc.Driver");

            // Database Connection
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/db",
                "root",
                "root"
            );

            System.out.println("Database Connected Successfully");
        }
        catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}


-- MySQL Table
CREATE DATABASE db;

USE db;

CREATE TABLE users (
    username VARCHAR(50),
    password VARCHAR(50)
);
