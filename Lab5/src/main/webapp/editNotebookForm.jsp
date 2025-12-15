<%@ page import="Models.Notebook" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    Notebook notebook = (Notebook) request.getAttribute("notebook");
    if (notebook == null) {
        response.sendRedirect("notebooks");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit notebook</title>
</head>
<body>
<h2>Edit notebook: <%= notebook.getName() %></h2>
<form action="notebooks" method="post">
    <input type="hidden" name="action" value="updateSubmit">
    <input type="hidden" name="id" value="<%= notebook.getId() %>">

    <label>Factory:</label><br>
    <input type="text" name="manufacturer" value="<%= notebook.getManufacturer() %>" required><br><br>

    <label>Name:</label><br>
    <input type="text" name="name" value="<%= notebook.getName() %>" required><br><br>

    <label>Pages:</label><br>
    <input type="number" name="pages" value="<%= notebook.getPages() %>" min="1" required><br><br>

    <label>Cover:</label><br>
    <input type="text" name="coverType" value="<%= notebook.getCoverType() %>" required><br><br>

    <label>Country:</label><br>
    <input type="text" name="country" value="<%= notebook.getCountry() %>" required><br><br>

    <label>Issue:</label><br>
    <input type="number" name="circulation" value="<%= notebook.getCirculation() %>" min="1" required><br><br>

    <label>Page:</label><br>
    <input type="text" name="pageStyle" value="<%= notebook.getPageStyle() %>" required><br><br>

    <button type="submit">Update</button>
    <a href="notebooks">Cancel</a>
</form>
</body>
</html>
