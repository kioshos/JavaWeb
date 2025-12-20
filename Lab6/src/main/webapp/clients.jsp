<%@ page import="Models.Client" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Clients</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 800px;
            margin: 40px auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        h1 {
            text-align: center;
            margin-bottom: 25px;
        }

        .top-actions {
            margin-bottom: 20px;
            text-align: right;
        }

        .top-actions a {
            padding: 10px 15px;
            background: #e9ecef;
            color: #333;
            text-decoration: none;
            border-radius: 5px;
        }

        .top-actions a:hover {
            background: #dce1e6;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }

        th {
            background-color: #f1f3f5;
        }

        tr:hover {
            background-color: #f8f9fa;
        }

        .empty {
            text-align: center;
            color: gray;
            padding: 20px;
        }

        .back {
            margin-top: 25px;
            text-align: center;
        }

        .back a {
            display: inline-block;
            padding: 10px 20px;
            background: #e9ecef;
            color: #333;
            text-decoration: none;
            border-radius: 5px;
        }

        .back a:hover {
            background: #dce1e6;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>Clients List</h1>

    <div class="top-actions">
        <a href="add-client">Add client</a>
    </div>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
        </tr>

        <%
            List<Client> clients = (List<Client>) request.getAttribute("clients");
            if (clients == null || clients.isEmpty()) {
        %>
        <tr>
            <td colspan="3" class="empty">Немає записів</td>
        </tr>
        <%
        } else {
            for (Client c : clients) {
        %>
        <tr>
            <td><%= c.getId() %></td>
            <td><%= c.getName() %></td>
            <td><%= c.getEmail() %></td>
        </tr>
        <%
                }
            }
        %>
    </table>

    <div class="back">
        <a href="index.jsp">Back to main</a>
    </div>
</div>

</body>
</html>
