package model;
import java.util.Date;
/**
 @author kainan
 */

public class Cliente {
    private int id;
    private String sabor;
    private String tipo;
    private String marca;
    private float preco;
    private int quantidade;
    private Date dia;
    private String usuario;
    private String senha;
    
    public int getId() {
        return this.id;
    }
    public void setId(int p_id) {
        this.id = p_id;
    }
    
    public String getSabor() {
        return this.sabor;
    }
    public void setSabor(String p_sabor) {
        this.sabor = p_sabor;
    }
    
    public String getTipo() {
        return this.tipo;
    }
    public void setTipo(String p_tipo) {
        this.tipo = p_tipo;
    }
    
    public String getMarca() {
        return this.marca;
    }
    public void setMarca(String p_marca) {
        this.marca = p_marca;
    }
    
    public float getPreco() {
        return this.preco;
    }
    public void setPreco(float p_preco) {
        this.preco = p_preco;
    }
    
    public int getQuantidade() {
        return this.quantidade;
    }
    public void setQuantidade(int p_quantidade) {
        this.quantidade = p_quantidade;
    }
    
    public Date getDia() {
        return this.dia;
    }
    public void setDia(Date p_dia) {
        this.dia = p_dia;
    }
    
    public String getUsuario() {
        return this.usuario;
    }
    public void setUsuario(String p_usuario) {
        this.usuario = p_usuario;
    }
    
    public String getSenha() {
        return this.senha;
    }
    public void setSenha(String p_senha) {
        this.senha = p_senha;
    }
}
