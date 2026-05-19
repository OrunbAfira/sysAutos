<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Cadastro - Oficina Mecanica</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="min-h-screen bg-slate-950 text-slate-100">
    <div class="relative isolate overflow-hidden">
        <div class="absolute inset-0 -z-10 bg-[radial-gradient(1200px_circle_at_10%_10%,rgba(14,116,144,0.35),transparent_60%),radial-gradient(900px_circle_at_90%_20%,rgba(234,88,12,0.25),transparent_55%)]"></div>
        <div class="mx-auto max-w-5xl px-6 py-16">
            <header class="mb-10">
                <p class="text-sm uppercase tracking-[0.3em] text-slate-400">Oficina Mecanica</p>
                <h1 class="mt-3 text-3xl font-semibold text-white sm:text-4xl">Criar conta de acesso</h1>
                <p class="mt-3 text-slate-300">Cadastre um usuario para acessar o painel da oficina.</p>
            </header>

            <section class="max-w-xl rounded-3xl border border-white/10 bg-white/5 p-8 shadow-2xl backdrop-blur">
                <div class="flex items-center justify-between">
                    <h2 class="text-xl font-semibold">Cadastro</h2>
                    <span class="rounded-full border border-amber-400/40 bg-amber-400/10 px-3 py-1 text-xs text-amber-200">Novo acesso</span>
                </div>

                <c:if test="${not empty erro}">
                    <div class="mt-6 rounded-2xl border border-rose-400/30 bg-rose-500/10 px-4 py-3 text-sm text-rose-200">
                        ${erro}
                    </div>
                </c:if>

                <form class="mt-8 space-y-5" method="post" action="${pageContext.request.contextPath}/register">
                    <div>
                        <label class="text-sm text-slate-300" for="usuario">Usuario</label>
                        <input id="usuario" name="usuario" type="text" required
                               class="mt-2 w-full rounded-2xl border border-white/10 bg-slate-900/70 px-4 py-3 text-slate-100 outline-none ring-amber-400/40 focus:ring-2" />
                    </div>
                    <div>
                        <label class="text-sm text-slate-300" for="senha">Senha</label>
                        <input id="senha" name="senha" type="password" required
                               class="mt-2 w-full rounded-2xl border border-white/10 bg-slate-900/70 px-4 py-3 text-slate-100 outline-none ring-amber-400/40 focus:ring-2" />
                    </div>
                    <div>
                        <label class="text-sm text-slate-300" for="confirmarSenha">Confirmar senha</label>
                        <input id="confirmarSenha" name="confirmarSenha" type="password" required
                               class="mt-2 w-full rounded-2xl border border-white/10 bg-slate-900/70 px-4 py-3 text-slate-100 outline-none ring-amber-400/40 focus:ring-2" />
                    </div>
                    <button type="submit"
                            class="w-full rounded-2xl bg-amber-400 px-4 py-3 text-sm font-semibold text-slate-900 transition hover:bg-amber-300">
                        Criar conta
                    </button>
                </form>

                <div class="mt-8 flex items-center justify-between text-xs text-slate-400">
                    <span>Ja tem cadastro?</span>
                    <a class="text-emerald-300 transition hover:text-emerald-200" href="${pageContext.request.contextPath}/login">Voltar para login</a>
                </div>
            </section>
        </div>
    </div>
</body>
</html>
