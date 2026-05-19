package com.oficina.model;

import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

public final class UsuarioStore {
    private static final List<Usuario> USUARIOS = new CopyOnWriteArrayList<>();

    static {
        USUARIOS.add(new Usuario("admin", "123"));
    }

    private UsuarioStore() {
    }

    public static boolean validar(String usuario, String senha) {
        if (isBlank(usuario) || isBlank(senha)) {
            return false;
        }

        for (Usuario item : USUARIOS) {
            if (usuario.equals(item.getUsuario()) && senha.equals(item.getSenha())) {
                return true;
            }
        }

        return false;
    }

    public static boolean existeUsuario(String usuario) {
        if (isBlank(usuario)) {
            return false;
        }

        for (Usuario item : USUARIOS) {
            if (usuario.equals(item.getUsuario())) {
                return true;
            }
        }

        return false;
    }

    public static boolean adicionar(Usuario usuario) {
        if (usuario == null || isBlank(usuario.getUsuario()) || isBlank(usuario.getSenha())) {
            return false;
        }

        if (existeUsuario(usuario.getUsuario())) {
            return false;
        }

        return USUARIOS.add(usuario);
    }

    private static boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
