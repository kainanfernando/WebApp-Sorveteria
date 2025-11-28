<%-- 
    Document   : registrar_pedido
    Created on : 18 de nov. de 2025
    Author     : kainan
--%>

<%@page import="java.text.SimpleDateFormat"%>
<%@page import="model.DAO.ClienteDAO"%>
<%@page import="model.Cliente"%>
<%@page contentType="text/html; charset=UTF-8"%>
<%@page import="config.Conecta_DB"%>
<%@page import="java.sql.*"%>
   
<% //personalizar a saida de info no style
    //Instância do objeto
    Cliente cli = new Cliente();

    cli.setSabor(request.getParameter("sabor"));
    cli.setTipo(request.getParameter("tipo"));
    cli.setMarca(request.getParameter("marca"));
    cli.setPreco(Float.parseFloat(request.getParameter("preco"))); 
    cli.setQuantidade(Integer.parseInt(request.getParameter("quantidade")));
    cli.setDia(new SimpleDateFormat("yyyy-MM-dd").parse( request.getParameter("dia")));

    //Sáida
    out.println("<br>Sabor do sorvete: " + cli.getSabor());
    out.println("<br>Tipo............: " + cli.getTipo());            
    out.println("<br>Marca...........: " + cli.getMarca()); 
    out.println("<br>Preço...........: " + cli.getPreco()); 
    out.println("<br>Quantidade......: " + cli.getQuantidade()); 
    out.println("<br>Data............: " + cli.getDia()); 

    //Salvar
    ClienteDAO cliDAO = new ClienteDAO();
    if (cliDAO.regis_pedido(cli)) {
        out.println("<br><h3 style='color:green;'> Produto inserido com sucesso!!! </h3>");
    }else{
        out.println("<br><h3 style='color:red;'> Produto não pode ser cadastrado!</h3>");            
    }

%>
