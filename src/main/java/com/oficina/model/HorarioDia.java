package com.oficina.model;

/**
 * Representa o horário de funcionamento de um dia da semana.
 * Os horários de abertura e fechamento seguem o formato HH:MM.
 * O padrão é 5 vagas por slot de 1 hora.
 */
public class HorarioDia {
    private boolean aberto;
    private String abertura;
    private String fechamento;
    private int vagas = 5;

    public HorarioDia() {}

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
