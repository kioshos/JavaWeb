<%@ page import="Models.Worker" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Workers</title>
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
    <h1>Workers List</h1>

    <div class="top-actions">
        <a href="add-worker">Add worker</a>
    </div>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
        </tr>

        <%
            List<Worker> workers = (List<Worker>) request.getAttribute("workers");
            if (workers == null || workers.isEmpty()) {
        %>
        <tr>
            <td colspan="3" class="empty">Немає записів</td>
        </tr>
        <%
        } else {
            for (Worker w : workers) {
        %>
        <tr>
            <td><%= w.getId() %></td>
            <td><%= w.getName() %></td>
            <td><%= w.getEmail() %></td>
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
