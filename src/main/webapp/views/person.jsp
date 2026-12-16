<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ page import="domain.Role"%>
<%@ page import="domain.Person"%>

<%
    Role r1 = new Role(1L, "директор");
    Role r2 = new Role(2L, "бухгалтер");
    Role r3 = new Role(3L, "менеджер");
    Role r4 = new Role(4L, "маркетолог");
    Role[] roles = new Role[]{r1, r2, r3, r4};
    pageContext.setAttribute("roles", roles);

    Person p1 = new Person(1L, "Иван", "Иванов", "+7 (961)-289-55-24", "ivanov@mail.ru", 1L, r1);
    Person p2 = new Person(2L, "Петр", "Петров", "+7 (961)-289-44-39", "petrov@mail.ru", 2L, r2);
    Person p3 = new Person(3L, "Сидор", "Сидоров", "+7 (961)-289-33-57", "sidorov@mail.ru", 3L, r3);
    Person p4 = new Person(4L, "Иван", "Иванов", "+7 (961)-289-44-39", "ivanov@mail.ru", 4L, r4);
    Person[] persons = new Person[]{p1, p2, p3, p4};
    pageContext.setAttribute("persons", persons);
%>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Сотрудники</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <script defer src="js/jquery-3.6.4.js"></script>
    <script defer src="js/bootstrap.bundle.min.js"></script>
</head>
<body>
<div class="container-fluid">
    <jsp:include page="/views/header.jsp" />

    <div class="container-fluid">
        <div class="row justify-content-start">
            <div class="col-8 border bg-light px-4">
                <h3>Список сотрудников</h3>
                <table class="table">
                    <thead>
                        <th scope="col">Код</th>
                        <th scope="col">Фамилия</th>
                        <th scope="col">Имя</th>
                        <th scope="col">Должность</th>
                        <th scope="col">Телефон</th>
                        <th scope="col">Эл.почта</th>
                        <th scope="col">Редактировать</th>
                        <th scope="col">Удалить</th>
                    </thead>
                    <tbody>
                        <c:forEach var="person" items="${persons}">
                            <tr>
                                <td>${person.getId()}</td>
                                <td>${person.getLastName()}</td>
                                <td>${person.getFirstName()}</td>
                                <td>${person.getRole()}</td>
                                <td>${person.getPhone()}</td>
                                <td>${person.getEmail()}</td>
                                <td width="20">
                                    <a href="#" role="button" class="btn btn-outline-primary">
                                        <img alt="Редактировать" src="images/icon-edit.png">
                                    </a>
                                </td>
                                <td width="20">
                                    <a href="#" role="button" class="btn btn-outline-primary">
                                        <img alt="Удалить" src="images/icon-delete.png">
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="col-4 border px-4">
                <form method="POST" action="">
                    <h3>Новый сотрудник</h3>
                    <br>
                    <div class="mb-3 row">
                        <label for="lastname" class="col-sm-3 col-form-label">Фамилия</label>
                        <div class="col-sm-7">
                            <input type="text" class="form-control" id="staticLastName" name="lastname" />
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="firstname" class="col-sm-3 col-form-label">Имя</label>
                        <div class="col-sm-7">
                            <input type="text" class="form-control" id="staticFirstName" name="firstname" />
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="rolename" class="col-sm-3 col-form-label">Должность</label>
                        <div class="col-sm-7">
                            <select name="role" class="form-control">
                                <option>Выберите должность</option>
                                <c:forEach var="role" items="${roles}">
                                    <option value="${role.getId()}">
                                        <c:out value="${role.getNameRole()}" />
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="phone" class="col-sm-3 col-form-label">Телефон</label>
                        <div class="col-sm-7">
                            <input type="text" class="form-control" id="staticphone" name="phone" />
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="email" class="col-sm-3 col-form-label">Эл.почта</label>
                        <div class="col-sm-7">
                            <input type="text" class="form-control" id="staticemail" name="email" />
                        </div>
                    </div>
                    <p><br>
                        <button type="submit" class="btn btn-primary">Добавить</button>
                    </p>
                </form>
            </div>
        </div>
    </div>

    <jsp:include page="/views/footer.jsp" />
</div>
</body>
</html>