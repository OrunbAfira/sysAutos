package com.oficina.model;

/**
 * Representa um agendamento de serviço na oficina.
 * Status possíveis: "CONFIRMADO" (padrão ao criar) ou "CANCELADO".
 * Datas no formato YYYY-MM-DD e horas no formato HH:MM.
 * A duração mínima é 1 hora (garantida pelo setter e construtor).
 */
public class Agendamento {
    private String id;
    private String emailCliente;
    private String servicoId;
    private String servicoNome;
    private String data;   // YYYY-MM-DD
    private String hora;   // HH:MM
    private String status; // CONFIRMADO | CANCELADO
    private String veiculoId;
    private String veiculoDescricao;
    private int    duracaoHoras = 1;

    public Agendamento() {}

    public Agendamento(String emailCliente, String servicoId, String servicoNome,
                       String data, String hora, String veiculoId, String veiculoDescricao,
                       int duracaoHoras) {
        this.emailCliente      = emailCliente;
        this.servicoId         = servicoId;
        this.servicoNome       = servicoNome;
        this.data              = data;
        this.hora              = hora;
        this.veiculoId         = veiculoId;
        this.veiculoDescricao  = veiculoDescricao;
        this.duracaoHoras      = Math.max(1, duracaoHoras);
        this.status            = "CONFIRMADO";
    }

    public String getId()            { return id; }
    public void   setId(String id)   { this.id = id; }

    public String getEmailCliente()              { return emailCliente; }
    public void   setEmailCliente(String v)      { this.emailCliente = v; }

    public String getServicoId()                 { return servicoId; }
    public void   setServicoId(String v)         { this.servicoId = v; }

    public String getServicoNome()               { return servicoNome; }
    public void   setServicoNome(String v)       { this.servicoNome = v; }

    public String getData()                      { return data; }
    public void   setData(String v)              { this.data = v; }

    public String getHora()                      { return hora; }
    public void   setHora(String v)              { this.hora = v; }

    public String getStatus()                    { return status; }
    public void   setStatus(String v)            { this.status = v; }

    public String getVeiculoId()                 { return veiculoId; }
    public void   setVeiculoId(String v)         { this.veiculoId = v; }

    public String getVeiculoDescricao()          { return veiculoDescricao; }
    public void   setVeiculoDescricao(String v)  { this.veiculoDescricao = v; }

    public int  getDuracaoHoras()                { return duracaoHoras; }
    public void setDuracaoHoras(int v)           { this.duracaoHoras = Math.max(1, v); }
}
