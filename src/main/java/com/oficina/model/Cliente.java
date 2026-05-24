package com.oficina.model;

/**
 * Representa um cliente da oficina.
 * Contém dados pessoais e métodos de formatação/mascaramento para exibição segura na UI.
 */
public class Cliente {
    private String id;
    private String nome;
    private String cpf;
    private String telefone;
    private String email;

    public Cliente() {}

    public Cliente(String id, String nome, String cpf, String telefone, String email) {
        this.id = id;
        this.nome = nome;
        this.cpf = cpf;
        this.telefone = telefone;
        this.email = email;
    }

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }

    public String getCpf() { return cpf; }
    public void setCpf(String cpf) { this.cpf = cpf; }

    public String getTelefone() { return telefone; }
    public void setTelefone(String telefone) { this.telefone = telefone; }

    /** Telefone formatado: (11) 99999-9999 ou (11) 9999-9999 */
    public String getTelefoneFormatado() {
        if (telefone == null || telefone.isBlank()) return "—";
        String d = telefone.replaceAll("[^0-9]", "");
        if (d.length() == 11) return "(" + d.substring(0,2) + ") " + d.substring(2,7) + "-" + d.substring(7);
        if (d.length() == 10) return "(" + d.substring(0,2) + ") " + d.substring(2,6) + "-" + d.substring(6);
        return telefone;
    }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    /** CPF: mostra apenas primeiros 3 digitos — ex: 123.***.***-** */
    public String getCpfMascarado() {
        if (cpf == null || cpf.isBlank()) return "—";
        String digits = cpf.replaceAll("[^0-9]", "");
        if (digits.length() < 3) return "***.***.***-**";
        return digits.substring(0, 3) + ".***.***-**";
    }

    /** Telefone: mostra DDD + 2 digitos — ex: (11) 9****-**34 */
    public String getTelefoneMascarado() {
        if (telefone == null || telefone.isBlank()) return "—";
        String digits = telefone.replaceAll("[^0-9]", "");
        if (digits.length() < 4) return "(**) *****-****";
        String inicio = digits.substring(0, Math.min(4, digits.length()));
        String fim    = digits.length() >= 2 ? digits.substring(digits.length() - 2) : "";
        return "(" + inicio.substring(0, 2) + ") " + inicio.substring(2) + "***-**" + fim;
    }

    /** Email: mostra 2 chars + dominio mascarado — ex: br***@g***.com */
    public String getEmailMascarado() {
        if (email == null || email.isBlank()) return "—";
        int at = email.indexOf('@');
        if (at < 0) return "***";
        String local  = email.substring(0, at);
        String domain = email.substring(at + 1);
        int dotIdx    = domain.lastIndexOf('.');
        String tld    = dotIdx >= 0 ? domain.substring(dotIdx) : "";
        String domBase = dotIdx >= 0 ? domain.substring(0, dotIdx) : domain;
        String localMask  = (local.length() > 2 ? local.substring(0, 2) : local) + "***";
        String domainMask = (domBase.length() > 1 ? domBase.substring(0, 1) : domBase) + "***" + tld;
        return localMask + "@" + domainMask;
    }
}
