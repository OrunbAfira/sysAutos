<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login - Oficina Mecanica</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="min-h-screen bg-slate-950 text-slate-100">
    <div class="relative isolate overflow-hidden">
        <div class="absolute inset-0 -z-10 bg-[radial-gradient(1200px_circle_at_10%_10%,rgba(14,116,144,0.35),transparent_60%),radial-gradient(900px_circle_at_90%_20%,rgba(234,88,12,0.25),transparent_55%)]"></div>
        <div class="mx-auto max-w-6xl px-6 py-16">
            <header class="mb-10">
                <p class="text-sm uppercase tracking-[0.3em] text-slate-400">Oficina Mecanica</p>
                <h1 class="mt-3 text-3xl font-semibold text-white sm:text-4xl">Acesso ao painel da oficina</h1>
                <p class="mt-3 text-slate-300">Controle rapido de ordens, pecas e status dos veiculos.</p>
            </header>

            <div class="grid gap-6 sm:grid-cols-2 lg:grid-cols-12 lg:grid-rows-6">
                <section class="sm:col-span-2 lg:col-span-7 lg:row-span-4 rounded-3xl border border-white/10 bg-white/5 p-8 shadow-2xl backdrop-blur">
                    <div class="flex items-center justify-between">
                        <h2 class="text-xl font-semibold">Entrar</h2>
                        <span class="rounded-full border border-emerald-400/40 bg-emerald-400/10 px-3 py-1 text-xs text-emerald-200">Sistema ativo</span>
                    </div>

                    <c:if test="${not empty erro}">
                        <div class="mt-6 rounded-2xl border border-rose-400/30 bg-rose-500/10 px-4 py-3 text-sm text-rose-200">
                            ${erro}
                        </div>
                    </c:if>
                    <c:if test="${not empty sessionScope.registroOk}">
                        <div class="mt-6 rounded-2xl border border-emerald-400/30 bg-emerald-500/10 px-4 py-3 text-sm text-emerald-200">
                            ${sessionScope.registroOk}
                        </div>
                        <c:remove var="registroOk" scope="session" />
                    </c:if>

                    <form class="mt-8 space-y-5" method="post" action="${pageContext.request.contextPath}/login">
                        <div>
                            <label class="text-sm text-slate-300" for="usuario">Usuario</label>
                            <input id="usuario" name="usuario" type="text" required
                                   class="mt-2 w-full rounded-2xl border border-white/10 bg-slate-900/70 px-4 py-3 text-slate-100 outline-none ring-emerald-400/40 focus:ring-2" />
                        </div>
                        <div>
                            <label class="text-sm text-slate-300" for="senha">Senha</label>
                            <input id="senha" name="senha" type="password" required
                                   class="mt-2 w-full rounded-2xl border border-white/10 bg-slate-900/70 px-4 py-3 text-slate-100 outline-none ring-emerald-400/40 focus:ring-2" />
                        </div>
                        <button type="submit"
                                class="w-full rounded-2xl bg-emerald-400 px-4 py-3 text-sm font-semibold text-slate-900 transition hover:bg-emerald-300">
                            Entrar no sistema
                        </button>
                    </form>

                    <div class="mt-6 text-sm text-slate-300">
                        Nao tem conta?
                        <a class="text-emerald-300 transition hover:text-emerald-200" href="${pageContext.request.contextPath}/register">Cadastre-se</a>
                    </div>

                    <div class="mt-8 flex items-center justify-between text-xs text-slate-400">
                        <span>Versao 1.0</span>
                        <span>Suporte tecnico 24h</span>
                    </div>
                </section>

                <section class="rounded-3xl border border-white/10 bg-gradient-to-br from-slate-900/80 to-slate-800/60 p-6 shadow-xl sm:col-span-1 lg:col-span-5 lg:row-span-2">
                    <p class="text-xs uppercase tracking-[0.25em] text-slate-400">Status da oficina</p>
                    <p class="mt-4 text-3xl font-semibold text-white">12 veiculos sendo reparados hoje</p>
                    <p class="mt-3 text-sm text-slate-300">Equipe em ritmo acelerado para entregar tudo no prazo.</p>
                </section>

                <section class="rounded-3xl border border-white/10 bg-white/5 p-6 shadow-xl sm:col-span-1 lg:col-span-3 lg:row-span-2">
                    <p class="text-xs uppercase tracking-[0.25em] text-slate-400">Horario</p>
                    <p class="mt-3 text-2xl font-semibold">08:00 - 18:30</p>
                    <p class="mt-2 text-sm text-slate-300">Telefone: (11) 3222-0909</p>
                    <p class="text-sm text-slate-300">WhatsApp: (11) 98888-9090</p>
                </section>

                <section class="flex items-center justify-center rounded-3xl border border-white/10 bg-emerald-400/10 p-6 shadow-xl sm:col-span-1 lg:col-span-2 lg:row-span-2">
                    <div class="rounded-2xl bg-emerald-400/20 p-4">
                        <svg class="h-12 w-12 text-emerald-200" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M5 13l1.5-5.5a2 2 0 011.9-1.5h7.2a2 2 0 011.9 1.5L19 13m-14 0h14m-14 0l-1.2 3.4A1 1 0 004.7 18h1.8m12.5-5l1.3 3.4a1 1 0 01-.9 1.3h-1.8M7 18a2 2 0 104 0m2 0a2 2 0 104 0" />
                        </svg>
                    </div>
                </section>
            </div>
        </div>
    </div>
</body>
</html>
