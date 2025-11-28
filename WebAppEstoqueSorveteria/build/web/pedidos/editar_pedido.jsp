<%-- 
    Document   : editar_pedido
    Created on : 25 de nov. de 2025
    Author     : kainan
--%>

<%@page import="model.DAO.ClienteDAO"%>
<%@page import="model.Cliente"%>
<%@page import="java.text.SimpleDateFormat"%>

<%
    String idStr = request.getParameter("id");

    ClienteDAO dao = new ClienteDAO();
    Cliente cli = dao.buscar_id_pedido(Integer.parseInt(idStr));
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Editar Pedido</title>

    <!-- Fonte Roboto -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;700&display=swap" rel="stylesheet">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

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
            max-width: 400px;
            text-align: center;
        }

        h2 {
            margin-bottom: 25px;
            color: #333;
            font-weight: 700;
        }

        label {
            display: block;
            text-align: left;
            margin-bottom: 5px;
            font-weight: 500;
            color: #444;
        }

        input, select {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 15px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
            transition: 0.2s;
        }

        input:focus, select:focus {
            border-color: #ff3366;
            outline: none;
            box-shadow: 0 0 5px rgba(255, 51, 102, 0.4);
        }

        .btn-submit {
            background-color: #ff3366;
            border: none;
            color: #fff;
            padding: 12px 0;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            width: 100%;
            font-weight: 600;
            transition: 0.2s;
        }

        .btn-submit:hover {
            background-color: #e62e5c;
        }

        .btn-back {
            display: inline-block;
            margin-top: 10px;
            padding: 10px 20px;
            background-color: #777;
            color: #fff;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 500;
            transition: 0.2s;
        }

        .btn-back:hover {
            background-color: #555;
        }
    </style>
</head>
<body>

<div class="container">

    <h2>Editar Pedido #<%= cli.getId() %></h2>

    <form method="post" action="update_pedidos.jsp">

        <input type="hidden" name="id" value="<%= cli.getId() %>">

        <label for="sabor">Sabor:</label>
        <input type="text" id="sabor" name="sabor" value="<%= cli.getSabor() %>" required>

        <label for="tipo">Tipo:</label>
        <select id="tipo" name="tipo" required>
            <option value="picole" <%= "picole".equals(cli.getTipo()) ? "selected" : "" %>>Picole</option>
            <option value="pote" <%= "pote".equals(cli.getTipo()) ? "selected" : "" %>>Pote de massa</option>
        </select>

        <label for="marca">Marca:</label>
        <input type="text" id="marca" name="marca" value="<%= cli.getMarca() %>" required>

        <label for="preco">Preço:</label>
        <input type="number" step="0.01" id="preco" name="preco" value="<%= cli.getPreco() %>" required>

        <label for="quantidade">Quantidade:</label>
        <input type="number" id="quantidade" name="quantidade" value="<%= cli.getQuantidade() %>" required>

        <label for="dia">Data:</label>
        <input type="date" id="dia" name="dia"
               value="<%= new SimpleDateFormat("yyyy-MM-dd").format(cli.getDia()) %>"
               required>

        <button type="submit" class="btn-submit">Salvar Alterações</button>
    </form>

    <a href="consulta_pedidos.jsp" class="btn-back">Voltar à Consulta</a>

</div>

</body>
</html>
