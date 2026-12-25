package servlets;

import dao.PesananDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private final PesananDAO dao = new PesananDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            req.setAttribute("list", dao.findAll());
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
        }
        req.setAttribute("activeMenu", "dashboard");
        req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
    }
}