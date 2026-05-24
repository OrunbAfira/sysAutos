package com.oficina.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import com.oficina.model.Cliente;
import com.oficina.model.ClienteStore;
import com.oficina.model.UsuarioStore;

/**
 * CRUD de clientes via POST com simulação de método HTTP pelo parâmetro "_method".
 * DELETE: remove o usuário via {@link UsuarioStore}.
 * PUT: atualiza nome/telefone/e-mail via {@link UsuarioStore}.
 * (sem _method): adiciona um cliente direto via {@link ClienteStore}.
 */
public class ClienteServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String method = request.getParameter("_method");
        if ("DELETE".equalsIgnoreCase(method)) {
            String id = request.getParameter("id");
            if (id != null && !id.isBlank()) {
                UsuarioStore.remover(id);
            }
        } else if ("PUT".equalsIgnoreCase(method)) {
            String id       = request.getParameter("id");
            String nome     = request.getParameter("nome");
            String telefone = request.getParameter("telefone");
            String email    = request.getParameter("email");
            UsuarioStore.atualizar(id, nome, telefone, email);
        } else {
            String nome = request.getParameter("nome");
            String cpf = request.getParameter("cpf");
            String telefone = request.getParameter("telefone");
            String email = request.getParameter("email");
            if (nome != null && !nome.isBlank()) {
                try {
                    ClienteStore.adicionar(new Cliente(null, nome, cpf, telefone, email));
                } catch (Exception ignored) {}
            }
        }

        response.sendRedirect(request.getContextPath() + "/dashboard");
    }
}
