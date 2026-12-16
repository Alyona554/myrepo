package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.List;

import domain.Role;
import exception.DAOException;
import dao.RoleDbDAO;
import dao.ConnectionProperty;

@WebServlet("/role")
public class RoleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    ConnectionProperty prop;

    public RoleServlet() throws FileNotFoundException, IOException {
        super();
        prop = new ConnectionProperty();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html; charset=UTF-8");
        String userPath;
        List<Role> roles;
        RoleDbDAO dao = new RoleDbDAO();

        try {
            roles = dao.findAll();
            request.setAttribute("roles", roles);
        } catch (DAOException e) {
            e.printStackTrace();
        }

        userPath = request.getServletPath();
        if ("/role".equals(userPath)) {
            request.getRequestDispatcher("/views/role.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        RoleDbDAO dao = new RoleDbDAO();

        String name = request.getParameter("inputRole");
        if (name != null && !name.trim().isEmpty()) {
            Role newRole = new Role(name.trim());
            try {
                Long index = dao.insert(newRole);
                System.out.println("Adding role result: " + index);
            } catch (DAOException e) {
                e.printStackTrace();
            }
        }
        doGet(request, response);
    }
}