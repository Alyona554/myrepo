<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ page import="domain.Role"%>
<%@ page import="domain.Person"%>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Редактирование данных</title>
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
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
            <div class="col-4 border px-4">
                <form method="POST" action="">
                    <h3>Редактирование данных</h3>
                    <br>
                    <input type="hidden" name="id" value="${personEdit.getId()}" />
                    <div class="mb-3 row">
                        <label for="idperson" class="col-sm-3 col-form-label">Код сотрудника</label>
                        <div class="col-sm-7">
                            <input type="text" class="form-control" readonly id="idperson"
                                   value="${personEdit.getId()}" />
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="lastname" class="col-sm-3 col-form-label">Фамилия</label>
                        <div class="col-sm-7">
                            <input type="text" class="form-control" id="staticLastName"
                                   name="lastname" value="${personEdit.getLastName()}" />
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="firstname" class="col-sm-3 col-form-label">Имя</label>
                        <div class="col-sm-7">
                            <input type="text" class="form-control" id="staticFirstName"
                                   name="firstname" value="${personEdit.getFirstName()}" />
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="rolename" class="col-sm-3 col-form-label">Должность</label>
                        <div class="col-sm-7">
                            <select name="role" class="form-control">
                                <option value="">Выберите должность</option>
                                <c:forEach var="role" items="${roles}">
                                    <option value="${role.getId()}"
                                        <c:if test="${role.getId() == personEdit.getIdRole()}">selected</c:if>>
                                        <c:out value="${role.getNameRole()}" />
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="phone" class="col-sm-3 col-form-label">Телефон</label>
                        <div class="col-sm-7">
                            <input type="text" class="form-control" id="staticphone"
                                   name="phone" value="${personEdit.getPhone()}" />
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label for="email" class="col-sm-3 col-form-label">Эл.почта</label>
                        <div class="col-sm-7">
                            <input type="text" class="form-control" id="staticemail"
                                   name="email" value="${personEdit.getEmail()}" />
                        </div>
                    </div>
                    <p>
                        <br>
                        <button type="submit" class="btn btn-primary">Редактировать</button>
                        <a href='<c:url value="/person" />' role="button" class="btn btn-secondary">Отменить</a>
                    </p>
                </form>
            </div>
        </div>
    </div>
    <jsp:include page="/views/footer.jsp" />
</div>
</body>
</html>