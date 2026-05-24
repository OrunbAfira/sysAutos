package com.oficina.model;

/**
 * Representa um veículo vinculado a um cliente (identificado por e-mail).
 * A placa é normalizada para maiúsculas e caracteres alfanuméricos no setter.
 */
public class Veiculo {
    private String id;
    private String emailCliente;
    private String marca;
    private String modelo;
    private String ano;
    private String placa;
    private String cor;

    public Veiculo() {}

    public Veiculo(String emailCliente, String marca, String modelo, String ano, String placa, String cor) {
        this.emailCliente = emailCliente;
        this.marca  = marca;
        this.modelo = modelo;
        this.ano    = ano;
        this.placa  = placa;
        this.cor    = cor;
    }

    public String getId()                      { return id; }
    public void   setId(String id)             { this.id = id; }

    public String getEmailCliente()            { return emailCliente; }
    public void   setEmailCliente(String v)    { this.emailCliente = v; }

    public String getMarca()                   { return marca; }
    public void   setMarca(String v)           { this.marca = v; }

    public String getModelo()                  { return modelo; }
    public void   setModelo(String v)          { this.modelo = v; }

    public String getAno()                     { return ano; }
    public void   setAno(String v)             { this.ano = v; }

    public String getPlaca()                   { return placa; }
    public void   setPlaca(String v)           { this.placa = v.toUpperCase().replaceAll("[^A-Z0-9]",""); }

    public String getCor()                     { return cor; }
    public void   setCor(String v)             { this.cor = v; }

    /** Exibe como "Marca Modelo (Ano) — PLACA" */
    public String getDescricao() {
        return marca + " " + modelo + " (" + ano + ") — " + placa;
    }

    /** Placa mascarada: mostra 3 primeiros chars — ex: ABC**** */
    public String getPlacaMascarada() {
        if (placa == null || placa.isBlank()) return "—";
        int show = Math.min(3, placa.length());
        return placa.substring(0, show) + "*".repeat(Math.max(0, placa.length() - show));
    }

    /** Descricao sem placa completa, para exibicao publica */
    public String getDescricaoMascarada() {
        return marca + " " + modelo + " (" + ano + ") — " + getPlacaMascarada();
    }
}
