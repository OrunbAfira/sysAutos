package com.oficina.model;

/**
 * Representa um usuário do sistema com credenciais de acesso.
 * A senha é armazenada em texto puro neste objeto; o hash BCrypt é responsabilidade de {@link UsuarioStore}.
 */
public class Usuario {
    private String senha;
    private String nome;
    private String cpf;
    private String telefone;
    private String email;

    public Usuario() {
    }

    public Usuario(String email, String senha, String nome, String cpf, String telefone) {
        this.email = email;
        this.senha = senha;
        this.nome = nome;
        this.cpf = cpf;
        this.telefone = telefone;
    }

    public String getSenha() { return senha; }
    public void setSenha(String senha) { this.senha = senha; }

    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }

    public String getCpf() { return cpf; }
    public void setCpf(String cpf) { this.cpf = cpf; }

    public String getTelefone() { return telefone; }
    public void setTelefone(String telefone) { this.telefone = telefone; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
}
