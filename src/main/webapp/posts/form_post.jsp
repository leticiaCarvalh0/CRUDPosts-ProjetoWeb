<jsp:directive.page contentType="text/html; charset=UTF-8" />
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap-icons.css">
    <title>Novo Post</title>
</head>
<body>
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-3"></div>
            
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h2 class="mb-0">Criar Nova Publicação</h2>
                    </div>
                    <div class="card-body">
                    <form action="${pageContext.request.contextPath}/posts/save" method="post">
                   
                            
                            <div class="mb-3">
                                <label for="user_id" class="form-label">Selecione o Autor:</label>
                                <select name="user_id" id="user_id" class="form-select" required>
                                    <option value="" disabled selected>Escolha um usuário...</option>
                                    <c:forEach var="u" items="${usuarios}">
                                        <option value="${u.id}">${u.name}</option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="mb-3">
                                <label for="post_content" class="form-label">O que você está pensando?</label>
                                <textarea name="post_content" id="post_content" 
                                          class="form-control" rows="4" 
                                          placeholder="Escreva algo legal..." required></textarea>
                            </div>

                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="${pageContext.request.contextPath}/posts" class="btn btn-secondary me-md-2">Cancelar</a>
                                <button type="submit" class="btn btn-success">Publicar Post</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
            
            <div class="col-md-3"></div>
        </div>
    </div>
</body>
</html>