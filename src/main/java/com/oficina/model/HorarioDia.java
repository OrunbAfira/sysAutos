package com.oficina.model;

public class HorarioDia {
    private boolean aberto;
    private String abertura;
    private String fechamento;

    public HorarioDia() {}

    private int vagas = 5;

    public HorarioDia(boolean aberto, String abertura, String fechamento) {
        this.aberto = aberto;
        this.abertura = abertura;
        this.fechamento = fechamento;
    }

    public HorarioDia(boolean aberto, String abertura, String fechamento, int vagas) {
        this.aberto = aberto;
        this.abertura = abertura;
        this.fechamento = fechamento;
        this.vagas = vagas;
    }

    public boolean isAberto() { return aberto; }
    public void setAberto(boolean aberto) { this.aberto = aberto; }

    public String getAbertura() { return abertura != null ? abertura : ""; }
    public void setAbertura(String abertura) { this.abertura = abertura; }

    public String getFechamento() { return fechamento != null ? fechamento : ""; }
    public void setFechamento(String fechamento) { this.fechamento = fechamento; }

    public int getVagas() { return vagas; }
    public void setVagas(int vagas) { this.vagas = vagas; }
}
