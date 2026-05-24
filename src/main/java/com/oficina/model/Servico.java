package com.oficina.model;

/**
 * Representa um tipo de serviço oferecido pela oficina (ex.: troca de óleo, alinhamento).
 * A duração padrão é 1 hora quando não especificada.
 */
public class Servico {
    private String id;
    private String nome;
    private String descricao;
    private Double preco;
    private int duracaoHoras = 1;

    public Servico() {}

    public Servico(String id, String nome, String descricao, Double preco, int duracaoHoras) {
        this.id           = id;
        this.nome         = nome;
        this.descricao    = descricao;
        this.preco        = preco;
        this.duracaoHoras = duracaoHoras;
    }

    public String getId()                        { return id; }
    public void   setId(String id)               { this.id = id; }

    public String getNome()                      { return nome; }
    public void   setNome(String nome)           { this.nome = nome; }

    public String getDescricao()                 { return descricao; }
    public void   setDescricao(String v)         { this.descricao = v; }

    public Double getPreco()                     { return preco; }
    public void   setPreco(Double preco)         { this.preco = preco; }

    public int  getDuracaoHoras()                { return duracaoHoras; }
    public void setDuracaoHoras(int v)           { this.duracaoHoras = v; }
}
