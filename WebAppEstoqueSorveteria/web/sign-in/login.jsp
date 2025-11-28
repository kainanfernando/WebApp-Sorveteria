<%-- 
    Document   : login
    Created on : 26 de nov. de 2025
    Author     : kainan
--%>

<%@ page import="model.DAO.ClienteDAO" %>
<%@ page import="model.Cliente" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light d-flex justify-content-center align-items-center vh-100">

<%
    String msg = "";
    String usuario = request.getParameter("usuario");
    String senha = request.getParameter("senha");

    if (usuario != null && senha != null) {
        ClienteDAO dao = new ClienteDAO();
        Cliente cli = dao.validarLogin(usuario, senha);

        if (cli != null) {
            session.setAttribute("usuarioLogado", cli.getUsuario());
            response.sendRedirect("../home.html");
            return;
        } else {
            msg = "Usuário ou senha inválidos!";
        }
    }
%>

    <!-- Card centralizado -->
    <div class="card shadow" style="width: 380px;">
        <div class="card-body text-center">

            <h3 class="mb-3 text-danger fw-bold">Erro no Login</h3>

            <% if (!msg.isEmpty()) { %>
                <div class="alert alert-danger" role="alert">
                    <%= msg %>
                </div>

                <a href="../index.html" class="btn btn-secondary w-100 mt-2">
                    Voltar ao Login
                </a>
            <% } %>

        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>


