package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.List;

import dao.ConnectionProperty;
import dao.PersonDbDAO;
import dao.RoleDbDAO;

import domain.Person;
import domain.Role;
import exception.DAOException;

@WebServlet("/person")
public class PersonsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    ConnectionProperty prop;

    public PersonsServlet() throws FileNotFoundException, IOException {
        super();
        prop = new ConnectionProperty();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html; charset=UTF-8");
        String userPath;
        List<Person> persons;
        List<Role> roles;

        RoleDbDAO daoRole = new RoleDbDAO();
        PersonDbDAO dao = new PersonDbDAO();

        try {
            persons = dao.findAll();
            roles = daoRole.findAll();
            for (Person person : persons) {
                person.setRole(daoRole.FindById(person.getIdRole(), roles));
            }
            request.setAttribute("persons", persons);
            request.setAttribute("roles", roles);
        } catch (DAOException e) {
            e.printStackTrace();
        }

        userPath = request.getServletPath();
        if ("/person".equals(userPath)) {
            request.getRequestDispatcher("/views/person.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}