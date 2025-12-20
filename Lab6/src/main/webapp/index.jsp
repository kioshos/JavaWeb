<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sales</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 400px;
            margin: 60px auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        h1 {
            text-align: center;
            margin-bottom: 25px;
        }

        ul {
            list-style: none;
            padding: 0;
        }

        li {
            margin-bottom: 15px;
        }

        a {
            display: block;
            padding: 10px;
            text-decoration: none;
            color: #333;
            background: #e9ecef;
            border-radius: 5px;
            text-align: center;
        }

        a:hover {
            background: #dce1e6;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>Sales</h1>
    <ul>
        <li><a href="workers">Workers List</a></li>
        <li><a href="clients">Clients List</a></li>
        <li><a href="orders">Orders List</a></li>
        <li><a href="products">Products List</a></li>
    </ul>
</div>

</body>
</html>
