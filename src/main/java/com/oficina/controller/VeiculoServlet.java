package com.oficina.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.oficina.model.Veiculo;
import com.oficina.model.VeiculoStore;

/**
 * Cadastro e remoção de veículos via POST com simulação de método HTTP pelo parâmetro "_method".
 * Veículos são vinculados ao e-mail do usuário autenticado na sessão.
 */
public class VeiculoServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String email = (String) session.getAttribute("usuario");
        String method = request.getParameter("_method");

        if ("DELETE".equalsIgnoreCase(method)) {
            String id = request.getParameter("id");
            if (id != null && !id.isBlank()) VeiculoStore.remover(id);
        } else {
            String marca  = request.getParameter("marca");
            String modelo = request.getParameter("modelo");
            String ano    = request.getParameter("ano");
            String placa  = request.getParameter("placa");
            String cor    = request.getParameter("cor");

            if (marca != null && !marca.isBlank() && modelo != null && !modelo.isBlank()) {
                Veiculo v = new Veiculo(email, marca, modelo, ano, placa, cor != null ? cor : "");
                VeiculoStore.adicionar(v);
            }
        }

        response.sendRedirect(request.getContextPath() + "/dashboard");
    }
}
