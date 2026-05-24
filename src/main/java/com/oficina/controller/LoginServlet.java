package com.oficina.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import com.oficina.model.UsuarioStore;

/**
 * Gerencia autenticação de usuários.
 * Implementa proteção contra força bruta: após {@code MAX_TENTATIVAS} falhas consecutivas,
 * a sessão é bloqueada por {@code BLOQUEIO_MS} milissegundos.
 * Após login bem-sucedido, invalida a sessão antiga para prevenir session fixation.
 */
public class LoginServlet extends HttpServlet {

    private static final int  MAX_TENTATIVAS = 5;
    private static final long BLOQUEIO_MS    = 15 * 60 * 1000L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        HttpSession session = request.getSession(true);
        Integer tentativas   = (Integer) session.getAttribute("loginTentativas");
        Long    bloqueadoAte = (Long)    session.getAttribute("loginBloqueadoAte");
        if (tentativas == null) tentativas = 0;

        if (bloqueadoAte != null && System.currentTimeMillis() < bloqueadoAte) {
            long restanteMin = (bloqueadoAte - System.currentTimeMillis()) / 60000 + 1;
            request.setAttribute("erro", "Acesso bloqueado. Tente novamente em " + restanteMin + " minuto(s).");
            request.setAttribute("bloqueado", true);
            request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
            return;
        }

        if (UsuarioStore.validar(email, senha)) {
            // Session fixation: descarta sessão antiga e cria nova limpa
            session.invalidate();
            HttpSession nova = request.getSession(true);
            nova.setAttribute("usuario", email);
            nova.setAttribute("usuarioRole", "admin@oficina.com".equalsIgnoreCase(email) ? "GESTOR" : "CLIENTE");
            response.sendRedirect(request.getContextPath() + "/dashboard");
        } else {
            tentativas++;
            session.setAttribute("loginTentativas", tentativas);
            int restantes = MAX_TENTATIVAS - tentativas;
            if (tentativas >= MAX_TENTATIVAS) {
                session.setAttribute("loginBloqueadoAte", System.currentTimeMillis() + BLOQUEIO_MS);
                session.setAttribute("loginTentativas", 0);
                request.setAttribute("erro", "Muitas tentativas incorretas. Acesso bloqueado por 15 minutos.");
                request.setAttribute("bloqueado", true);
            } else {
                String aviso = restantes <= 2 ? " Voce tem " + restantes + " tentativa(s) restante(s)." : "";
                request.setAttribute("erro", "E-mail ou senha incorretos." + aviso);
            }
            request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
        }
    }
}
