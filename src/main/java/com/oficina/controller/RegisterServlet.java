package com.oficina.controller;

import com.oficina.model.Usuario;
import com.oficina.model.UsuarioStore;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Gerencia o cadastro de novos usuários.
 * Valida campos obrigatórios, formato de e-mail, CPF, política de senha
 * (mínimo 8 chars, 1 maiúscula, 1 número, 1 especial) e aceite da Política de Privacidade.
 * Registra o consentimento LGPD com data/hora e IP do cliente.
 */
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String nome          = request.getParameter("nome");
        String cpf           = request.getParameter("cpf") == null ? "" : request.getParameter("cpf").replaceAll("[^0-9]", "");
        String telefone      = request.getParameter("telefone");
        String email         = request.getParameter("email");
        String senha         = request.getParameter("senha");
        String confirmarSenha = request.getParameter("confirmarSenha");
        String consentimento = request.getParameter("consentimento");

        if (!"on".equals(consentimento)) {
            request.setAttribute("erro", "Voce precisa aceitar a Politica de Privacidade para se cadastrar.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }

        if (isBlank(nome) || isBlank(email) || isBlank(senha) || isBlank(confirmarSenha)) {
            request.setAttribute("erro", "Preencha todos os campos obrigatorios.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }

        if (!email.matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$")) {
            request.setAttribute("erro", "Informe um e-mail valido.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }

        if (!cpf.isEmpty() && cpf.length() != 11) {
            request.setAttribute("erro", "CPF invalido. Informe os 11 digitos.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }

        if (senha.length() < 8) {
            request.setAttribute("erro", "A senha deve ter pelo menos 8 caracteres.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }

        if (!senha.matches(".*[A-Z].*")) {
            request.setAttribute("erro", "A senha deve conter pelo menos 1 letra maiuscula.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }

        if (!senha.matches(".*[0-9].*")) {
            request.setAttribute("erro", "A senha deve conter pelo menos 1 numero.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }

        if (!senha.matches(".*[^A-Za-z0-9].*")) {
            request.setAttribute("erro", "A senha deve conter pelo menos 1 caractere especial.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }

        if (!senha.equals(confirmarSenha)) {
            request.setAttribute("erro", "As senhas nao conferem.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }

        if (UsuarioStore.existeEmail(email)) {
            request.setAttribute("erro", "E-mail ja cadastrado.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }

        String ip = request.getHeader("X-Forwarded-For");
        if (ip == null || ip.isBlank()) ip = request.getRemoteAddr();
        String dataConsentimento = java.time.Instant.now().toString();

        Usuario novoUsuario = new Usuario(email, senha, nome, cpf, telefone);
        UsuarioStore.adicionar(novoUsuario, dataConsentimento, ip);

        HttpSession session = request.getSession(true);
        session.setAttribute("registroOk", "Cadastro realizado. Faca o login.");
        response.sendRedirect(request.getContextPath() + "/login");
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
