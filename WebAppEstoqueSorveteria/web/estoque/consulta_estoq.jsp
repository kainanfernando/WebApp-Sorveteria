<%-- 
    Document   : consulta_estoq
    Created on : 4 de nov. de 2025
    Author     : kainan
    a fazeer : colocar os botoes com funcao edit e exclud no select
--%>

<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.Cliente"%>
<%@page import="model.DAO.ClienteDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Consulta de Estoque</title>

    <!-- Fonte Roboto -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #ff3366;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .container {
            background-color: #fff;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            width: 100%;
            max-width: 900px;
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
            font-size: 22px;
            font-weight: 700;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 15px;
        }

        th, td {
            padding: 10px 12px;
            text-align: center;
        }

        th {
            background-color: #ff3366;
            color: white;
            font-weight: 700;
        }

        tr:nth-child(even) {
            background-color: #f7f7f7;
        }

        tr:hover {
            background-color: #ffe6ee;
        }

        td a {
            text-decoration: none;
            font-size: 18px;
            transition: 0.2s;
        }

        td a:hover {
            opacity: 0.6;
        }

        .delete {
            color: #d9534f;
            font-weight: bold;
        }

        .edit {
            color: #0275d8;
            font-weight: bold;
        }

        p {
            font-weight: bold;
            text-align: right;
            margin-top: 10px;
            color: #444;
        }

        .back-btn {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 20px;
            background-color: #ff3366;
            color: #fff;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 600;
            transition: 0.2s;
        }

        .back-btn:hover {
            background-color: #e62e5c;
        }

    </style>
</head>

<body>

<div class="container">

    <h2>Consulta de Estoque Completa</h2>

    <%  
        String deleteId = request.getParameter("deleteId");
        if (deleteId != null) {
            ClienteDAO dao = new ClienteDAO();
            dao.delete_estoq(Integer.parseInt(deleteId));
        }
        ClienteDAO cliDAO = new ClienteDAO();
        List<Cliente> lst = cliDAO.consulta_geral();
        int n_reg = 0;
    %>

    <table>
        <tr>
            <th>ID</th>
            <th>Sabor</th>
            <th>Tipo</th>
            <th>Marca</th>
            <th>Preço</th>
            <th>Qtd.</th>
            <th>Excluir</th>
            <th>Editar</th>
        </tr>

        <%
            if (lst != null && !lst.isEmpty()) {
                for (Cliente c : lst) {
        %>

        <tr>
            <td><%= c.getId() %></td>
            <td><%= c.getSabor() %></td>
            <td><%= c.getTipo() %></td>
            <td><%= c.getMarca() %></td>
            <td>R$ <%= c.getPreco() %></td>
            <td><%= c.getQuantidade() %></td>

            <td>
                <a class="delete"
                   href="consulta_estoq.jsp?deleteId=<%= c.getId() %>"
                   onclick="return confirm('Deseja excluir esse sabor?');">🗑</a>
            </td>

            <td>
                <a class="edit"
                   href="editar_estoque.jsp?id=<%= c.getId() %>">✏️</a>
            </td>
        </tr>

        <%
                    n_reg++;
                }
            } else {
        %>

        <tr>
            <td colspan="8">Nenhum registro encontrado.</td>
        </tr>

        <% } %>

    </table>

    <p>Total de registros: <%= n_reg %></p>

    <a href="../home.html" class="back-btn">Voltar ao Menu</a>

</div>

</body>
</html>

