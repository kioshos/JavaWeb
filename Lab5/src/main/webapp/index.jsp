<%@ page import="Models.Notebook" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Notebooks</title>
</head>
<body>
<h2>Netobook list</h2>
<a href="statistics.jsp">Country statistic</a> |
<a href="addNotebookForm.jsp">Add</a> |
<a href="notebooks">Reset</a>

<form action="filter-by-pages" method="get" style="margin-bottom:10px;">
    <label>Pages:</label>
    <input type="number" name="pages" min="1" required>
    <button type="submit">Apply</button>
</form>

<form action="filter-by-circulation" method="get" style="margin-bottom:20px;">
    <label>Issue:</label>
    <input type="number" name="circulation" min="1" required>
    <button type="submit">Apply</button>
</form>

<hr>

<table border="1" width="100%" style="text-align: center">
    <tr>
        <th>ID</th><th>Firm</th><th>Name</th><th>Pages</th><th>Cover</th>
        <th>Country</th><th>Issue</th><th>Page</th><th>Actions</th>
    </tr>
    <%
        List<Notebook> list = (List<Notebook>) request.getAttribute("notebooks");
        if (list != null && !list.isEmpty()) {
            for (Notebook notebook : list) {
    %>
    <tr>
        <td><%= notebook.getId() %></td>
        <td><%= notebook.getManufacturer() %></td>
        <td><%= notebook.getName() %></td>
        <td><%= notebook.getPages() %></td>
        <td><%= notebook.getCoverType() %></td>
        <td><%= notebook.getCountry() %></td>
        <td><%= notebook.getCirculation() %></td>
        <td><%= notebook.getPageStyle() %></td>
        <td>
            <form action="notebooks" method="post" style="display:inline;">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" value="<%= notebook.getId() %>">
                <button type="submit"
                        style="background:none;border:none;color:blue;text-decoration:underline;cursor:pointer;padding:0;">
                    Редагувати
                </button>
            </form>

            |

            <form action="notebooks" method="post" style="display:inline;">
                <input type="hidden" name="action" value="delete">
                <input type="hidden" name="id" value="<%= notebook.getId() %>">
                <button type="submit"
                        style="background:none;border:none;color:red;text-decoration:underline;cursor:pointer;padding:0;">
                    Delete
                </button>
            </form>
        </td>
    </tr>
    <%
        }
    } else {
    %>
    <tr><td colspan="9">There is no notebooks</td></tr>
    <%
        }
    %>
</table>

<hr>
<h3>Total:</h3>
<%
    Object[] maxCountry = (Object[]) request.getAttribute("maxCountry");
    Object[] minCountry = (Object[]) request.getAttribute("minCountry");

    Object[] maxCompanyName = (Object[]) request.getAttribute("maxCompanyName");
    Object[] minCompanyName = (Object[]) request.getAttribute("minCompanyName");
    if (maxCountry != null && minCountry != null) {
%>
<p><b>Country with the most notebooks:</b> <%= maxCountry[0] %> (<%= maxCountry[1] %>)</p>
<p><b>Less notebooks has </b> <%= minCountry[0] %> (<%= minCountry[1] %>)</p>
<p><b>Manufacturer has:</b> <%= maxCompanyName[0] %> (<%= maxCompanyName[1] %>)</p>
<p><b>The worst manufacturer :</b> <%= minCompanyName[0] %> (<%= minCompanyName[1] %>)</p>
<%
} else {
%>
<p>Not enough data.</p>
<%
    }
%>
</body>
</html>