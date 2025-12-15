package org.example.lab5;

import Persistence.NotebookRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/countries")
public class CountryServlet extends HttpServlet {
    private NotebookRepository repository = new NotebookRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Object[]> countryStats = repository.getCountryStatistics();

        req.setAttribute("countryStats", countryStats);
        req.getRequestDispatcher("statistics.jsp").forward(req, resp);
    }
}
