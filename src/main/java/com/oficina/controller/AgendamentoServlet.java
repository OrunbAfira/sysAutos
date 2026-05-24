package com.oficina.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Map;

import com.oficina.model.Agendamento;
import com.oficina.model.AgendamentoStore;
import com.oficina.model.HorarioDia;
import com.oficina.model.HorarioStore;
import com.oficina.model.VagaStore;

/**
 * Processa operações de agendamento via POST com simulação de método HTTP pelo parâmetro "_method".
 * CANCEL: cancela o agendamento e libera as vagas nos slots correspondentes.
 * REAGENDAR: troca data/hora liberando slots antigos e reservando os novos (com rollback em caso de falha).
 * (sem _method): cria um novo agendamento após verificar disponibilidade de vagas.
 */
public class AgendamentoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String email  = (String) session.getAttribute("usuario");
        String method = request.getParameter("_method");

        // ── CANCELAR ──────────────────────────────────────────────────────────
        if ("CANCEL".equalsIgnoreCase(method)) {
            String id = request.getParameter("id");
            Agendamento ag = AgendamentoStore.buscarPorId(id);
            if (ag != null && "CONFIRMADO".equals(ag.getStatus())) {
                int horaInicio = Integer.parseInt(ag.getHora().split(":")[0]);
                VagaStore.liberarSlots(ag.getData(), horaInicio, ag.getDuracaoHoras());
                AgendamentoStore.cancelar(id);
                redirecionar(request, response, "sucesso", "Agendamento cancelado.");
            } else {
                redirecionar(request, response, "erro", "Agendamento nao encontrado ou ja cancelado.");
            }
            return;
        }

        // ── REAGENDAR ─────────────────────────────────────────────────────────
        if ("REAGENDAR".equalsIgnoreCase(method)) {
            String id       = request.getParameter("id");
            String dataHora = request.getParameter("dataHora");
            Agendamento ag  = AgendamentoStore.buscarPorId(id);
            if (ag == null) {
                redirecionar(request, response, "erro", "Agendamento nao encontrado.");
                return;
            }
            String[] partes = (dataHora != null) ? dataHora.split("T") : new String[0];
            if (partes.length < 2) {
                redirecionar(request, response, "erro", "Selecione a nova data e horario.");
                return;
            }
            String novaData = partes[0];
            String novaHora = partes[1];
            Map<String, HorarioDia> horario = HorarioStore.carregar();
            java.time.LocalDate ldN = java.time.LocalDate.parse(novaData);
            int dowN = ldN.getDayOfWeek().getValue();
            HorarioDia diaN = horario.get(VagaStore.DIA_MAP[dowN == 7 ? 0 : dowN]);
            if (diaN == null || !diaN.isAberto()) {
                redirecionar(request, response, "erro", "A oficina nao atende neste dia.");
                return;
            }
            int novaHoraInicio = Integer.parseInt(novaHora.split(":")[0]);
            int dur = ag.getDuracaoHoras();
            // Libera slots antigos (só se era CONFIRMADO)
            if ("CONFIRMADO".equals(ag.getStatus())) {
                int oldH = Integer.parseInt(ag.getHora().split(":")[0]);
                VagaStore.liberarSlots(ag.getData(), oldH, dur);
            }
            // Tenta reservar novos slots
            boolean reservado = VagaStore.tentarReservar(novaData, novaHoraInicio, dur, diaN.getVagas());
            if (!reservado) {
                // Rollback: recria reserva nos slots antigos
                if ("CONFIRMADO".equals(ag.getStatus())) {
                    int oldH = Integer.parseInt(ag.getHora().split(":")[0]);
                    VagaStore.tentarReservar(ag.getData(), oldH, dur, diaN.getVagas());
                }
                redirecionar(request, response, "erro", "Horario esgotado para o novo horario escolhido.");
                return;
            }
            AgendamentoStore.reagendar(id, novaData, novaHora);
            redirecionar(request, response, "sucesso", "Reagendado para " + novaData + " as " + novaHora + ".");
            return;
        }

        // ── NOVO AGENDAMENTO ──────────────────────────────────────────────────
        String servicoId   = request.getParameter("servicoId");
        String servicoNome = request.getParameter("servicoNome");
        String dataHora    = request.getParameter("dataHora");

        if (dataHora == null || dataHora.isBlank()) {
            redirecionar(request, response, "erro", "Selecione uma data e horario.");
            return;
        }
        String[] partes = dataHora.split("T");
        if (partes.length < 2) {
            redirecionar(request, response, "erro", "Data/hora invalida.");
            return;
        }
        String data = partes[0];
        String hora = partes[1];

        java.time.LocalDate ld = java.time.LocalDate.parse(data);
        int dowJava = ld.getDayOfWeek().getValue();
        int dowJS   = dowJava == 7 ? 0 : dowJava;
        String diaKey = VagaStore.DIA_MAP[dowJS];

        Map<String, HorarioDia> horario = HorarioStore.carregar();
        HorarioDia dia = horario.get(diaKey);
        if (dia == null || !dia.isAberto()) {
            redirecionar(request, response, "erro", "A oficina nao atende neste dia.");
            return;
        }

        String duracaoStr = request.getParameter("duracaoHoras");
        int duracao = 1;
        try { duracao = Integer.parseInt(duracaoStr); } catch (Exception ignored) {}
        int horaInicio = Integer.parseInt(hora.split(":")[0]);

        boolean reservado = VagaStore.tentarReservar(data, horaInicio, duracao, dia.getVagas());
        if (!reservado) {
            redirecionar(request, response, "erro", "Horario esgotado! As vagas para " + hora + " em " + data + " foram preenchidas.");
            return;
        }

        String veiculoId   = request.getParameter("veiculoId");
        String veiculoDesc = request.getParameter("veiculoDescricao");
        AgendamentoStore.registrar(new Agendamento(email, servicoId, servicoNome, data, hora, veiculoId, veiculoDesc, duracao));

        String msg = "Agendamento confirmado para " + data + " as " + hora + ".";
        redirecionar(request, response, "sucesso", msg);
    }

    private void redirecionar(HttpServletRequest req, HttpServletResponse res,
                               String tipo, String msg) throws IOException {
        req.getSession(true).setAttribute("agendamento_" + tipo, msg);
        res.sendRedirect(req.getContextPath() + "/dashboard");
    }
}
