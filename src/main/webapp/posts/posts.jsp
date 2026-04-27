<jsp:directive.page contentType="text/html; charset=UTF-8" />
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap-icons.css">
    <title>Posts - Facebook CRUD</title>
</head>
<body>
    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h1>Listagem de Posts</h1>
            <div>
                <a href="${pageContext.request.contextPath}/posts/form" class="btn btn-primary">
                    <i class="bi bi-plus-lg"></i> Novo Post
                </a>
                <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline-secondary">
                    <i class="bi bi-house"></i> Home
                </a>
            </div>
        </div>

        <div class="card shadow-sm">
            <div class="card-body">
                <table class="table table-hover">
                    <thead class="table-light">
                        <tr>
                            <th>ID</th>
                            <th>Usuário</th>
                            <th>Conteúdo</th>
                            <th>Data</th>
                            <th class="text-center">Ações</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${posts}">
                            <tr>
                                <td>${p.id}</td>
                                <td><strong>${p.user.name}</strong></td>
                                <td>${p.content}</td>
                                <td>${p.postDate}</td>
                                <td class="text-center">
                                    <a href="${pageContext.request.contextPath}/posts/update?postId=${p.id}" 
                                       class="btn btn-sm btn-outline-warning me-2">
                                        <i class="bi bi-pencil"></i> Editar
                                    </a>
                                    
                                    <a href="${pageContext.request.contextPath}/posts/delete?postId=${p.id}" 
                                       class="btn btn-sm btn-outline-danger"
                                       onclick="return confirm('Deseja realmente excluir este post?')">
                                        <i class="bi bi-trash"></i> Excluir
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                        
                        <c:if test="${empty posts}">
                            <tr>
                                <td colspan="5" class="text-center text-muted">Nenhum post cadastrado.</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
</body>
</html>