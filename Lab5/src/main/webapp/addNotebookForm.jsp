<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add notebook</title>
</head>
<body>
<h2>Add new notebook</h2>

<form action="notebooks" method="post">
    <label>Manufacturer: <input type="text" name="manufacturer" required></label><br>
    <label>Name: <input type="text" name="name" required></label><br>
    <label>Pages: <input type="number" name="pages" required></label><br>
    <label>Cover: <input type="text" name="cover" required></label><br>
    <label>Country: <input type="text" name="country" required></label><br>
    <label>Volume: <input type="number" name="volume" required></label><br>
    <label>Page style: <input type="text" name="pageStyle" required></label><br><br>
    <input type="submit" value="Add">
</form>

<a href="notebooks">Back to list</a>
</body>
</html>
