<%-- 
    Document   : update_pedidos
    Created on : 25 de nov. de 2025
    Author     : kainan
--%>

<%@page import="model.Cliente"%>
<%@page import="model.DAO.ClienteDAO"%>
<%
    request.setCharacterEncoding("UTF-8");

    Cliente cli = new Cliente();
    cli.setId(Integer.parseInt(request.getParameter("id")));
    cli.setSabor(request.getParameter("sabor"));
    cli.setTipo(request.getParameter("tipo"));
    cli.setMarca(request.getParameter("marca"));
    cli.setPreco(Float.parseFloat(request.getParameter("preco")));
    cli.setQuantidade(Integer.parseInt(request.getParameter("quantidade")));

    java.sql.Date dataSql = java.sql.Date.valueOf(request.getParameter("dia"));
    cli.setDia(dataSql);

    ClienteDAO dao = new ClienteDAO();
    dao.update_pedido(cli);

    // redirecionar de volta ao select
    response.sendRedirect("consulta_pedidos.jsp");
%>