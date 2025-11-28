package model.DAO;

import config.Conecta_DB;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.List;
import model.Cliente;

/*
@author kainan
 */
public class ClienteDAO {
    
    //usuarios (Login)
    public Cliente validarLogin(String usuario, String senha) throws ClassNotFoundException {
        Cliente cli = null;
        Connection conn = null;

        try {
            conn = Conecta_DB.conectar();
            String sql = "SELECT * FROM usuarios WHERE usuario = ? AND senha = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);

            pstmt.setString(1, usuario);
            pstmt.setString(2, senha);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                cli = new Cliente();
                cli.setId(rs.getInt("id"));
                cli.setUsuario(rs.getString("usuario"));
                cli.setSenha(rs.getString("senha"));
            }
            rs.close();
            pstmt.close();
            conn.close();

            } catch (Exception e) {
                throw new RuntimeException("Erro ao validar login", e);
        }
        return cli;
    }         
    //estoque
    public List <Cliente> consulta_geral() throws ClassNotFoundException{
        List<Cliente> lst = new ArrayList<>();
        Connection conn = null; 
        Statement stmt = null;
        ResultSet rs = null;
        try{           
            conn = Conecta_DB.conectar();
            stmt = conn.createStatement();
            String sql = "select * from estoque order by marca";  
            rs = stmt.executeQuery(sql);
            
            // Apresentar o resultado do "rs"
            while (rs.next()){
                Cliente cli = new Cliente();
                cli.setId(Integer.parseInt(rs.getString("id")));
                cli.setSabor(rs.getString("sabor"));
                cli.setTipo(rs.getString("tipo"));
                cli.setMarca(rs.getString("marca"));
                cli.setPreco(Float.parseFloat( rs.getString("preco")) );
                cli.setQuantidade(Integer.parseInt(rs.getString("quantidade")));
                lst.add(cli);                
                }
            }catch (SQLException ex) {
                ex.printStackTrace();
            } finally{
            try{
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e){
                e.printStackTrace();
            }
        }
        return lst;
    }
    
    public boolean cadastrar( Cliente p_cliente ) throws ClassNotFoundException{
        Connection conn = null;        
        try{           
            conn = Conecta_DB.conectar();
            String sql = "INSERT into estoque (sabor, tipo, marca, preco, quantidade) VALUES (?,?,?,?,?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, p_cliente.getSabor());
            pstmt.setString(2, p_cliente.getTipo());
            pstmt.setString(3, p_cliente.getMarca());
            pstmt.setFloat(4, p_cliente.getPreco());
            pstmt.setInt(5, p_cliente.getQuantidade());
            
            int linhasAfetadas = pstmt.executeUpdate();
            conn.close();
            return linhasAfetadas > 0;
        }catch(SQLException ex){
            ex.printStackTrace();
            return false;
        }        
    }
    
    public Cliente buscar_id_estoque(int id) throws ClassNotFoundException {
    Connection conn = null;
    Cliente cli = null;

    try {
        conn = Conecta_DB.conectar();
        String sql = "SELECT * FROM estoque WHERE id = ?";
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setInt(1, id);

        ResultSet rs = pstmt.executeQuery();

        if (rs.next()) {
            cli = new Cliente();
            cli.setId(rs.getInt("id"));
            cli.setSabor(rs.getString("sabor"));
            cli.setTipo(rs.getString("tipo"));
            cli.setMarca(rs.getString("marca"));
            cli.setPreco(rs.getFloat("preco"));
            cli.setQuantidade(rs.getInt("quantidade"));
        }

        conn.close();

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return cli;
}
    
    public boolean update_estoque (Cliente p_cliente) throws ClassNotFoundException {
        Connection conn = null;
        try {
            conn = Conecta_DB.conectar();
            String sql = "UPDATE estoque SET sabor = ?,tipo = ?, marca = ?, preco = ?, quantidade= ? WHERE id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            
            pstmt.setString(1, p_cliente.getSabor());
            pstmt.setString(2, p_cliente.getTipo());
            pstmt.setString(3, p_cliente.getMarca());
            pstmt.setFloat(4, p_cliente.getPreco());
            pstmt.setInt(5, p_cliente.getQuantidade());
            pstmt.setInt(6, p_cliente.getId());

            int linhasAfetadas = pstmt.executeUpdate();
            
            conn.close();
            
            return linhasAfetadas > 0;
            
            }catch(SQLException ex){
                ex.printStackTrace();
            return false;
        }  
    }
    
    public void delete_estoq(int id) throws ClassNotFoundException {
        Connection conn = null; 
        try {
            conn = Conecta_DB.conectar();
            String sql = "Delete FROM estoque where id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
            conn.close();
    }   catch (SQLException e){
                e.printStackTrace();
            }
    }
    
    
    //pedidos
    public List <Cliente> pedido_geral() throws ClassNotFoundException{
        List<Cliente> lst = new ArrayList<>();
        Connection conn = null; 
        Statement stmt = null;
        ResultSet rs = null;
        try{           
            conn = Conecta_DB.conectar();
            stmt = conn.createStatement();
            String sql = "select * from pedidos order by marca";  
            rs = stmt.executeQuery(sql);
            
            // Apresentar o resultado do "rs"
            while (rs.next()){
                Cliente cli = new Cliente();
                cli.setId(Integer.parseInt(rs.getString("id")));
                cli.setSabor(rs.getString("sabor"));
                cli.setTipo(rs.getString("tipo"));
                cli.setMarca(rs.getString("marca"));
                cli.setPreco(Float.parseFloat( rs.getString("preco")) );
                cli.setQuantidade(Integer.parseInt(rs.getString("quantidade")));
                cli.setDia(rs.getDate("dia"));
                lst.add(cli);                
                }
            }catch (SQLException ex) {
                ex.printStackTrace();
            } finally{
            try{
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e){
                e.printStackTrace();
            }
        }
        return lst;
    }
    
    public boolean regis_pedido( Cliente p_cliente ) throws ClassNotFoundException{
        Connection conn = null;        
        try{           
            conn = Conecta_DB.conectar();
            String sql = "INSERT into pedidos (sabor, tipo, marca, preco, quantidade, dia) VALUES (?,?,?,?,?,?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, p_cliente.getSabor());
            pstmt.setString(2, p_cliente.getTipo());
            pstmt.setString(3, p_cliente.getMarca());
            pstmt.setFloat(4, p_cliente.getPreco());
            pstmt.setInt(5, p_cliente.getQuantidade());
            
            //Conversão da data
            java.util.Date dataUtil = p_cliente.getDia();
            java.sql.Date dataSql = new java.sql.Date(dataUtil.getTime());
            pstmt.setDate(6, dataSql);
            
            int linhasAfetadas = pstmt.executeUpdate();
            conn.close();
            return linhasAfetadas > 0;
        }catch(SQLException ex){
            ex.printStackTrace();
            return false;
        }        
    }
    
    public Cliente buscar_id_pedido(int id) throws ClassNotFoundException {
    Connection conn = null;
    Cliente cli = null;

    try {
        conn = Conecta_DB.conectar();
        String sql = "SELECT * FROM pedidos WHERE id = ?";
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setInt(1, id);

        ResultSet rs = pstmt.executeQuery();

        if (rs.next()) {
            cli = new Cliente();
            cli.setId(rs.getInt("id"));
            cli.setSabor(rs.getString("sabor"));
            cli.setTipo(rs.getString("tipo"));
            cli.setMarca(rs.getString("marca"));
            cli.setPreco(rs.getFloat("preco"));
            cli.setQuantidade(rs.getInt("quantidade"));
            cli.setDia(rs.getDate("dia"));
        }

        conn.close();

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return cli;
}
    
    public boolean update_pedido(Cliente p_cliente) throws ClassNotFoundException {
        Connection conn = null;
        try {
            conn = Conecta_DB.conectar();
            String sql = "UPDATE pedidos SET sabor = ?,tipo = ?, marca = ?, preco = ?, quantidade= ?, dia = ? WHERE id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            
            pstmt.setString(1, p_cliente.getSabor());
            pstmt.setString(2, p_cliente.getTipo());
            pstmt.setString(3, p_cliente.getMarca());
            pstmt.setFloat(4, p_cliente.getPreco());
            pstmt.setInt(5, p_cliente.getQuantidade());
            
            //Conversão da data
            java.util.Date dataUtil = p_cliente.getDia();
            java.sql.Date dataSql = new java.sql.Date(dataUtil.getTime());
            pstmt.setDate(6, dataSql);
            
            pstmt.setInt(7, p_cliente.getId());

            int linhasAfetadas = pstmt.executeUpdate();
            
            conn.close();
            
            return linhasAfetadas > 0;
            
            }catch(SQLException ex){
                ex.printStackTrace();
            return false;
        }  
    }
    
    public void delete_pedido(int id) throws ClassNotFoundException {
        Connection conn = null; 
        try {
            conn = Conecta_DB.conectar();
            String sql = "Delete FROM pedidos where id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
            conn.close();
    }   catch (SQLException e){
                e.printStackTrace();
            }
    }
    
}