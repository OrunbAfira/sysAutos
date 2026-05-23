package com.oficina.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import com.oficina.model.ServicoStore;
import com.oficina.model.UsuarioStore;
import com.oficina.model.HorarioStore;
import com.oficina.model.VagaStore;
import com.oficina.model.AgendamentoStore;
import com.oficina.model.VeiculoStore;

public class DashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        request.setAttribute("listaServicos", ServicoStore.listar());
        request.setAttribute("listaClientes", UsuarioStore.listarClientes());

        if ("GESTOR".equals(session.getAttribute("usuarioRole"))) {
            com.oficina.model.LogStore.registrar(
                "ACESSO_LISTA_CLIENTES",
                (String) session.getAttribute("usuario"),
                "Gestor visualizou lista de clientes"
            );
        }

        // Veiculos agrupados por email do cliente (para GESTOR)
        if ("GESTOR".equals(session.getAttribute("usuarioRole"))) {
            java.util.Map<String, java.util.List<com.oficina.model.Veiculo>> veiculosPorCliente = new java.util.HashMap<>();
            for (com.oficina.model.Veiculo v : com.oficina.model.VeiculoStore.listarTodos()) {
                veiculosPorCliente
                    .computeIfAbsent(v.getEmailCliente(), k -> new java.util.ArrayList<>())
                    .add(v);
            }
            request.setAttribute("veiculosPorCliente", veiculosPorCliente);
        }

        String email = (String) session.getAttribute("usuario");
        String role  = (String) session.getAttribute("usuarioRole");
        boolean isGestor = "GESTOR".equals(role);

        // Paginacao do Controle de Agenda
        final int PAGE_SIZE = 10;
        java.util.List<com.oficina.model.Agendamento> todosAgendamentos =
            isGestor ? AgendamentoStore.listarTodos() : AgendamentoStore.listarPorEmail(email);
        int agTotal = todosAgendamentos.size();
        int agPage;
        try { agPage = Math.max(0, Integer.parseInt(request.getParameter("agPage"))); }
        catch (Exception e) { agPage = 0; }
        int agTotalPages = (int) Math.ceil((double) agTotal / PAGE_SIZE);
        agPage = Math.min(agPage, Math.max(0, agTotalPages - 1));
        int fromIdx = agPage * PAGE_SIZE;
        int toIdx   = Math.min(fromIdx + PAGE_SIZE, agTotal);
        request.setAttribute("listaAgendamentos", todosAgendamentos.subList(fromIdx, toIdx));
        request.setAttribute("agPage",       agPage);
        request.setAttribute("agTotalPages", agTotalPages);
        request.setAttribute("agTotal",      agTotal);
        request.setAttribute("agFrom",       agTotal == 0 ? 0 : fromIdx + 1);
        request.setAttribute("agTo",         toIdx);

        if (!isGestor) {
            request.setAttribute("meusVeiculos", VeiculoStore.listarPorEmail(email));
        }
        java.util.Map<String, com.oficina.model.HorarioDia> horario = HorarioStore.carregar();
        request.setAttribute("horario", horario);
        request.setAttribute("horarioJson", HorarioStore.toJson(horario));
        java.util.List<com.oficina.model.Agendamento> todosAg = AgendamentoStore.listarTodos();
        java.util.Map<String, Integer> vagasMap = VagaStore.calcularDisponiveis(todosAg, horario);
        request.setAttribute("vagasJson", VagaStore.toJson(vagasMap));
        request.setAttribute("horarioDias", HorarioStore.DIAS);
        request.setAttribute("horarioDiasLabel", HorarioStore.DIAS_LABEL);

        if (isGestor) {
            String agendaView = coalesce(request.getParameter("agendaView"), "diaria");
            String agendaDateParam = request.getParameter("agendaDate");
            java.time.LocalDate agendaDate = (agendaDateParam != null && !agendaDateParam.isBlank())
                ? java.time.LocalDate.parse(agendaDateParam)
                : java.time.LocalDate.now();

            String ctx = request.getContextPath();
            request.setAttribute("agendaView", agendaView);
            request.setAttribute("agendaDateStr", agendaDate.toString());

            if ("semanal".equals(agendaView)) {
                // Semana: segunda a domingo
                int dow = agendaDate.getDayOfWeek().getValue(); // 1=seg...7=dom
                java.time.LocalDate monday = agendaDate.minusDays(dow - 1);
                java.time.LocalDate sunday = monday.plusDays(6);

                java.util.List<String>                        semanaChaves = new java.util.ArrayList<>();
                java.util.List<String>                        semanaLabels = new java.util.ArrayList<>();
                java.util.Map<String, java.util.List<com.oficina.model.Agendamento>> semanaMap = new java.util.LinkedHashMap<>();
                String[] DIAS_ABREV = {"Seg","Ter","Qua","Qui","Sex","Sab","Dom"};
                for (int i = 0; i < 7; i++) {
                    java.time.LocalDate d = monday.plusDays(i);
                    String key = d.toString();
                    semanaChaves.add(key);
                    semanaLabels.add(DIAS_ABREV[i] + " " + d.getDayOfMonth() + "/" + String.format("%02d", d.getMonthValue()));
                    semanaMap.put(key, new java.util.ArrayList<>());
                }
                for (com.oficina.model.Agendamento ag : todosAg) {
                    if (!"CANCELADO".equals(ag.getStatus()) && semanaMap.containsKey(ag.getData())) {
                        semanaMap.get(ag.getData()).add(ag);
                    }
                }
                for (java.util.List<com.oficina.model.Agendamento> l : semanaMap.values()) {
                    l.sort(java.util.Comparator.comparing(com.oficina.model.Agendamento::getHora));
                }
                request.setAttribute("semanaChaves", semanaChaves);
                request.setAttribute("semanaLabels", semanaLabels);
                request.setAttribute("semanaMap",    semanaMap);
                request.setAttribute("agendaLabel",  fmt(monday) + " – " + fmt(sunday));
                request.setAttribute("agendaPrevUrl", ctx + "/dashboard?agendaView=semanal&agendaDate=" + agendaDate.minusWeeks(1));
                request.setAttribute("agendaNextUrl", ctx + "/dashboard?agendaView=semanal&agendaDate=" + agendaDate.plusWeeks(1));
            } else {
                java.util.List<com.oficina.model.Agendamento> diaLista = new java.util.ArrayList<>();
                for (com.oficina.model.Agendamento ag : todosAg) {
                    if (!"CANCELADO".equals(ag.getStatus()) && agendaDate.toString().equals(ag.getData())) {
                        diaLista.add(ag);
                    }
                }
                diaLista.sort(java.util.Comparator.comparing(com.oficina.model.Agendamento::getHora));
                request.setAttribute("agendaDiaLista", diaLista);
                request.setAttribute("agendaLabel",    fmtLong(agendaDate));
                request.setAttribute("agendaPrevUrl",  ctx + "/dashboard?agendaView=diaria&agendaDate=" + agendaDate.minusDays(1));
                request.setAttribute("agendaNextUrl",  ctx + "/dashboard?agendaView=diaria&agendaDate=" + agendaDate.plusDays(1));
            }
            request.setAttribute("agendaTodayUrl", ctx + "/dashboard?agendaView=" + agendaView);
        }
        request.getRequestDispatcher("/dashboard.jsp").forward(request, response);
    }

    private static String coalesce(String a, String b) { return (a != null && !a.isBlank()) ? a : b; }

    private static final String[] MESES = {"janeiro","fevereiro","marco","abril","maio","junho",
        "julho","agosto","setembro","outubro","novembro","dezembro"};
    private static final String[] DIAS_SEMANA = {"domingo","segunda-feira","terca-feira","quarta-feira",
        "quinta-feira","sexta-feira","sabado"};

    private static String fmt(java.time.LocalDate d) {
        return String.format("%02d/%02d/%d", d.getDayOfMonth(), d.getMonthValue(), d.getYear());
    }
    private static String fmtLong(java.time.LocalDate d) {
        int dow = d.getDayOfWeek().getValue() % 7; // 0=dom
        return DIAS_SEMANA[dow].substring(0,1).toUpperCase() + DIAS_SEMANA[dow].substring(1)
            + ", " + d.getDayOfMonth() + " de " + MESES[d.getMonthValue()-1] + " de " + d.getYear();
    }

    private static String agendamentosToJson(java.util.List<com.oficina.model.Agendamento> lista) {
        StringBuilder sb = new StringBuilder("[");
        boolean first = true;
        for (com.oficina.model.Agendamento ag : lista) {
            if (!first) sb.append(",");
            sb.append("{")
              .append("\"id\":\"").append(esc(ag.getId())).append("\",")
              .append("\"data\":\"").append(esc(ag.getData())).append("\",")
              .append("\"hora\":\"").append(esc(ag.getHora())).append("\",")
              .append("\"servicoNome\":\"").append(esc(ag.getServicoNome())).append("\",")
              .append("\"emailCliente\":\"").append(esc(ag.getEmailCliente())).append("\",")
              .append("\"veiculoDescricao\":\"").append(esc(ag.getVeiculoDescricao())).append("\",")
              .append("\"duracaoHoras\":").append(ag.getDuracaoHoras()).append(",")
              .append("\"status\":\"").append(esc(ag.getStatus())).append("\"")
              .append("}");
            first = false;
        }
        sb.append("]");
        return sb.toString();
    }

    private static String esc(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\").replace("\"", "\\\"");
    }
}
