package com.oficina.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

import com.oficina.model.HorarioDia;
import com.oficina.model.HorarioStore;

/**
 * Salva a configuração de horário de funcionamento da oficina (dias/horários/vagas por dia).
 * Parâmetros de formulário: "aberto_{dia}", "abertura_{dia}", "fechamento_{dia}", "vagas_{dia}".
 */
public class HorarioServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Map<String, HorarioDia> horario = new LinkedHashMap<>();
        for (String dia : HorarioStore.DIAS) {
            boolean aberto    = request.getParameter("aberto_" + dia) != null;
            String abertura   = nvl(request.getParameter("abertura_"  + dia), "08:00");
            String fechamento = nvl(request.getParameter("fechamento_" + dia), "18:00");
            int vagas         = parseInt(request.getParameter("vagas_" + dia), 5);
            horario.put(dia, new HorarioDia(aberto, abertura, fechamento, vagas));
        }

        HorarioStore.salvar(horario);
        response.sendRedirect(request.getContextPath() + "/dashboard");
    }

    private String nvl(String v, String def) {
        return (v == null || v.isBlank()) ? def : v;
    }

    private int parseInt(String v, int def) {
        try { return Integer.parseInt(v); } catch (Exception e) { return def; }
    }
}
