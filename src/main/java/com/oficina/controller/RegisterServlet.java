package com.oficina.controller;

import com.oficina.model.Usuario;
import com.oficina.model.UsuarioStore;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

public class RegisterServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String usuario = request.getParameter("usuario");
        String senha = request.getParameter("senha");
        String confirmarSenha = request.getParameter("confirmarSenha");

        if (isBlank(usuario) || isBlank(senha) || isBlank(confirmarSenha)) {
            request.setAttribute("erro", "Preencha todos os campos.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }

        if (!senha.equals(confirmarSenha)) {
            request.setAttribute("erro", "As senhas nao conferem.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }

        if (UsuarioStore.existeUsuario(usuario)) {
            request.setAttribute("erro", "Usuario ja cadastrado.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }

        Usuario novoUsuario = new Usuario(usuario, senha);
        UsuarioStore.adicionar(novoUsuario);

        HttpSession session = request.getSession(true);
        session.setAttribute("registroOk", "Cadastro realizado. Faca o login.");
        response.sendRedirect(request.getContextPath() + "/login");
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
