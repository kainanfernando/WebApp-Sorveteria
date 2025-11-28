<%-- 
    Document   : consulta_pedidos
    Created on : 18 de nov. de 2025
    Author     : kaina
--%>

<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.Cliente"%>
<%@page import="model.DAO.ClienteDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Consulta de Pedidos </title>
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
            <h2>------> Consulta de Pedido Completa <------</h2>
            <%  
                String deleteId = request.getParameter("deleteId");
                if (deleteId != null) {
                    ClienteDAO dao = new ClienteDAO();
                    dao.delete_pedido(Integer.parseInt(deleteId));
                }
                ClienteDAO cliDAO = new ClienteDAO();
                List<Cliente> lst = cliDAO.pedido_geral();         
                int n_reg = 0;
            %>
            <table>
                <tr>
                    <th>Identificador</th>
                    <th>Sabor</th>
                    <th>Tipo</th>
                    <th>Marca</th>
                    <th>Preco</th>
                    <th>Quantidade</th>
                    <th>Data</th>
                    <th>Excluir</th>                    
                    <th>Editar</th>                    
                </tr>   

            <%    
                if (lst != null && !lst.isEmpty()) {
                for (int i = 0; i < lst.size(); i++) {
                    Cliente c = lst.get(i);
            %>        
                <tr>
                    <td><%=lst.get(i).getId()%></td>
                    <td><%=lst.get(i).getSabor()%></td>
                    <td><%=lst.get(i).getTipo()%></td>
                    <td><%=lst.get(i).getMarca()%></td>
                    <td><%=lst.get(i).getPreco()%></td>
                    <td><%=lst.get(i).getQuantidade()%></td>
                    <td><%=lst.get(i).getDia()%></td>
                    <td>
                        <a class="delete"
                            href="consulta_pedidos.jsp?deleteId=<%= c.getId() %>"
                           onclick="return confirm('Deseja excluir esse pedido?');">🗑</a>
                    </td>
                    <td>
                        <a class="edit"
                            href="editar_pedido.jsp?id=<%= c.getId() %>">✏️</a>
                    </td>
                            
                </tr>
            <%
                n_reg++;}
            } else {
            %>
                <tr>
                    <td colspan="6">Nenhum registro encontrado.</td>
                </tr>
            <%
                }
            %>
    </table>

    <p>Total de registros: <%= n_reg %></p>
</div>
    </body>
</html>
