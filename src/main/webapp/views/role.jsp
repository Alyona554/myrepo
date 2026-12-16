<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ page import="domain.Role"%>

<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Должности</title>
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
                <h3>Список должностей</h3>
                <table class="table">
                    <thead>
                        <th scope="col">Код</th>
                        <th scope="col">Должность</th>
                        <th scope="col">Редактировать</th>
                        <th scope="col">Удалить</th>
                    </thead>
                    <tbody>
                        <c:forEach var="role" items="${roles}">
                            <tr>
                                <td>${role.getId()}</td>
                                <td>${role.getNameRole()}</td>
                                <td width="20">
                                    <a href="<c:url value='/editrole?id=${role.getId()}' />"
                                       role="button" class="btn btn-outline-primary">
                                        <img alt="Редактировать" src="images/icon-edit.png">
                                    </a>
                                </td>
                                <td width="20">
                                    <a href="<c:url value='/deleterole?id=${role.getId()}' />"
                                       role="button" class="btn btn-outline-primary">
                                        <img alt="Удалить" src="images/icon-delete.png"
                                             onclick="return confirm('Удалить должность с кодом: ' + ${role.getId()} + '?')">
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
            <div class="col-4 border px-4">
                <form method="POST" action="">
                    <h3>Новая должность</h3>
                    <div class="mb-3">
                        <br>
                        <label for="inputRole" class="col-sm-3 col-form-label">Должность</label>
                        <div class="col-sm-6">
                            <input type="text" name="inputRole" class="form-control" id="personRole" />
                        </div>
                    </div>
                    <p>
                        <br><br><br>
                        <button type="submit" class="btn btn-primary">Добавить</button>
                        <br>
                    </p>
                </form>
            </div>
        </div>
    </div>
    <jsp:include page="/views/footer.jsp" />
</div>
</body>
</html>