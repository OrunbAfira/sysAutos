package com.oficina.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import com.oficina.model.Servico;
import com.oficina.model.ServicoStore;

/**
 * Cadastro e remoção de serviços via POST com simulação de método HTTP pelo parâmetro "_method".
 * O preço aceita vírgula como separador decimal (formato BR).
 */
public class ServicoServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String method = request.getParameter("_method");
        if ("DELETE".equalsIgnoreCase(method)) {
            String id = request.getParameter("id");
            if (id != null && !id.isBlank()) {
                ServicoStore.remover(id);
            }
        } else {
            String nome      = request.getParameter("nome");
            String descricao = request.getParameter("descricao");
            String precoStr  = request.getParameter("preco");
            String duracaoStr = request.getParameter("duracaoHoras");
            if (nome != null && !nome.isBlank() && precoStr != null && !precoStr.isBlank()) {
                double preco = Double.parseDouble(precoStr.replace(",","."));
                int duracao  = 1;
                try { duracao = Integer.parseInt(duracaoStr); } catch (Exception ignored) {}
                ServicoStore.adicionar(new Servico(null, nome, descricao, preco, Math.max(1, duracao)));
            }
        }

        response.sendRedirect(request.getContextPath() + "/dashboard");
    }
}
