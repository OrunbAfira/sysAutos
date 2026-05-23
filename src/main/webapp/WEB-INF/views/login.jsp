<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login - Oficina Mecanica</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" referrerpolicy="no-referrer" />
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
                        <span class="rounded-full border border-emerald-400/40 bg-emerald-400/10 px-3 py-1 text-xs text-emerald-200">
                            <i class="fa-solid fa-circle-check mr-1"></i>Sistema ativo
                        </span>
                    </div>

                    <c:if test="${not empty erro}">
                        <div class="mt-6 flex items-start gap-3 rounded-2xl border px-4 py-3 text-sm
                            ${bloqueado ? 'border-orange-400/30 bg-orange-500/10 text-orange-200' : 'border-rose-400/30 bg-rose-500/10 text-rose-200'}">
                            <i class="fa-solid ${bloqueado ? 'fa-lock' : 'fa-triangle-exclamation'} mt-0.5 shrink-0"></i>
                            <span>${erro}</span>
                        </div>
                    </c:if>
                    <c:if test="${not empty sessionScope.registroOk}">
                        <div class="mt-6 flex items-center gap-3 rounded-2xl border border-emerald-400/30 bg-emerald-500/10 px-4 py-3 text-sm text-emerald-200">
                            <i class="fa-solid fa-circle-check shrink-0"></i>
                            <span>${sessionScope.registroOk}</span>
                        </div>
                        <c:remove var="registroOk" scope="session" />
                    </c:if>

                    <form class="mt-8 space-y-5" method="post" action="${pageContext.request.contextPath}/login">
                        <div>
                            <label class="text-sm text-slate-300" for="email">E-mail</label>
                            <input id="email" name="email" type="email" required autocomplete="email"
                                   class="mt-2 w-full rounded-2xl border border-white/10 bg-slate-900/70 px-4 py-3 text-slate-100 outline-none ring-emerald-400/40 focus:ring-2 transition" />
                        </div>
                        <div>
                            <div class="flex items-center justify-between">
                                <label class="text-sm text-slate-300" for="senha">Senha</label>
                            </div>
                            <div class="relative mt-2">
                                <input id="senha" name="senha" type="password" required autocomplete="current-password"
                                       class="w-full rounded-2xl border border-white/10 bg-slate-900/70 px-4 py-3 pr-12 text-slate-100 outline-none ring-emerald-400/40 focus:ring-2 transition" />
                                <button type="button" onclick="toggleSenha('senha','icone-senha')"
                                        class="absolute right-4 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-200 transition">
                                    <i id="icone-senha" class="fa-regular fa-eye text-sm"></i>
                                </button>
                            </div>
                        </div>
                        <button type="submit" ${bloqueado ? 'disabled' : ''}
                                class="w-full rounded-2xl bg-emerald-400 px-4 py-3 text-sm font-semibold text-slate-900 transition hover:bg-emerald-300 disabled:opacity-50 disabled:cursor-not-allowed">
                            <i class="fa-solid fa-arrow-right-to-bracket mr-2"></i>Entrar no sistema
                        </button>
                    </form>

                    <div class="mt-6 flex items-center justify-between text-sm text-slate-300">
                        <span>Nao tem conta?
                            <a class="text-emerald-300 transition hover:text-emerald-200 font-medium" href="${pageContext.request.contextPath}/register">Cadastre-se</a>
                        </span>
                    </div>

                    <div class="mt-8 flex items-center justify-between text-xs text-slate-500">
                        <span><i class="fa-solid fa-shield-halved mr-1"></i>Conexao segura</span>
                        <span>v1.0 — Suporte 24h</span>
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
    <script>
        function toggleSenha(inputId, iconId) {
            var input = document.getElementById(inputId);
            var icon  = document.getElementById(iconId);
            if (input.type === 'password') {
                input.type = 'text';
                icon.className = 'fa-regular fa-eye-slash text-sm';
            } else {
                input.type = 'password';
                icon.className = 'fa-regular fa-eye text-sm';
            }
        }
    </script>
</body>
</html>