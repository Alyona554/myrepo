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

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html; charset=UTF-8");
        String userPath;
        List<Person> persons;
        List<Role> roles;

        RoleDbDAO daoRole = new RoleDbDAO();
        PersonDbDAO dao = new PersonDbDAO();

        try {
            roles = daoRole.findAll();
            request.setAttribute("roles", roles);

            persons = dao.findAll();
            for (Person person : persons) {
                person.setRole(daoRole.FindById(person.getIdRole(), roles));
            }
            request.setAttribute("persons", persons);
        } catch (DAOException e) {
            e.printStackTrace();
        }

        userPath = request.getServletPath();
        if ("/person".equals(userPath)) {
            request.getRequestDispatcher("/views/person.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        PersonDbDAO dao = new PersonDbDAO();

        String firstName = request.getParameter("firstname");
        String lastName = request.getParameter("lastname");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String roleParam = request.getParameter("role");

        Long idRole = null;
        if (roleParam != null && !roleParam.isEmpty() && !roleParam.equals("Выберите должность")) {
            try {
                idRole = Long.parseLong(roleParam);
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        if (idRole != null) {
            Person newPerson = new Person(null, firstName, lastName, phone, email, idRole, null);
            try {
                Long index = dao.insert(newPerson);
                System.out.println("Adding person result: " + index);
            } catch (DAOException e) {
                e.printStackTrace();
            }
        }

        doGet(request, response);
    }
}