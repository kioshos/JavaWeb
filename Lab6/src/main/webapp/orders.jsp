<%@ page import="Models.Order" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Orders</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 900px;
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
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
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

        form {
            margin-bottom: 20px;
            display: flex;
            gap: 15px;
            align-items: center;
        }

        label {
            font-size: 14px;
        }

        input[type="date"] {
            padding: 6px;
            border-radius: 4px;
            border: 1px solid #ccc;
        }

        button {
            padding: 7px 15px;
            border: none;
            background: #e9ecef;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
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
    <h1>Orders List</h1>

    <div class="top-actions">
        <a href="add-order">Add order</a>
    </div>

    <form method="get" action="orders">
        <label>
            From:
            <input type="date" name="from"
                   value="<%= request.getParameter("from") != null ? request.getParameter("from") : "" %>">
        </label>

        <label>
            To:
            <input type="date" name="to"
                   value="<%= request.getParameter("to") != null ? request.getParameter("to") : "" %>">
        </label>

        <button type="submit">Фільтрувати</button>
    </form>

    <table>
        <tr>
            <th>ID</th>
            <th>Client</th>
            <th>Date</th>
            <th>Details</th>
        </tr>

        <%
            List<Order> orders = (List<Order>) request.getAttribute("orders");
            if (orders == null || orders.isEmpty()) {
        %>
        <tr>
            <td colspan="4" class="empty">Немає записів</td>
        </tr>
        <%
        } else {
            for (Order o : orders) {
        %>
        <tr>
            <td><%= o.getId() %></td>
            <td><%= o.getClient() != null ? o.getClient().getName() : "(empty)" %></td>
            <td><%= o.getDate() %></td>
            <td><a href="orders?id=<%= o.getId() %>">View</a></td>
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
