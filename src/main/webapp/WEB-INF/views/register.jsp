<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Cadastro - Oficina Mecânica</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" referrerpolicy="no-referrer" />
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
                    <span class="rounded-full border border-amber-400/40 bg-amber-400/10 px-3 py-1 text-xs text-amber-200">
                        <i class="fa-solid fa-user-plus mr-1"></i>Novo acesso
                    </span>
                </div>

                <c:if test="${not empty erro}">
                    <div class="mt-6 flex items-start gap-3 rounded-2xl border border-rose-400/30 bg-rose-500/10 px-4 py-3 text-sm text-rose-200">
                        <i class="fa-solid fa-triangle-exclamation mt-0.5 shrink-0"></i>
                        <span>${erro}</span>
                    </div>
                </c:if>

                <form id="formCadastro" class="mt-8 space-y-5" method="post" action="${pageContext.request.contextPath}/register">
                    <!-- Nome -->
                    <div>
                        <label class="text-sm text-slate-300" for="nome">Nome completo <span class="text-rose-400">*</span></label>
                        <input id="nome" name="nome" type="text" required autocomplete="name"
                               class="mt-2 w-full rounded-2xl border border-white/10 bg-slate-900/70 px-4 py-3 text-slate-100 outline-none ring-amber-400/40 focus:ring-2 transition" />
                    </div>

                    <!-- CPF + Telefone -->
                    <div class="grid grid-cols-2 gap-4">
                        <div>
                            <label class="text-sm text-slate-300" for="cpf">CPF</label>
                            <input id="cpf" name="cpf" type="text" placeholder="000.000.000-00" maxlength="14" inputmode="numeric"
                                   class="mt-2 w-full rounded-2xl border border-white/10 bg-slate-900/70 px-4 py-3 text-slate-100 outline-none ring-amber-400/40 focus:ring-2 transition" />
                        </div>
                        <div>
                            <label class="text-sm text-slate-300" for="telefone">Telefone</label>
                            <input id="telefone" name="telefone" type="text" placeholder="(00) 00000-0000" maxlength="15" inputmode="numeric"
                                   class="mt-2 w-full rounded-2xl border border-white/10 bg-slate-900/70 px-4 py-3 text-slate-100 outline-none ring-amber-400/40 focus:ring-2 transition" />
                        </div>
                    </div>

                    <!-- Email -->
                    <div>
                        <label class="text-sm text-slate-300" for="email">E-mail <span class="text-rose-400">*</span></label>
                        <input id="email" name="email" type="email" required autocomplete="email"
                               class="mt-2 w-full rounded-2xl border border-white/10 bg-slate-900/70 px-4 py-3 text-slate-100 outline-none ring-amber-400/40 focus:ring-2 transition" />
                    </div>

                    <!-- Senha -->
                    <div>
                        <label class="text-sm text-slate-300" for="senha">Senha <span class="text-rose-400">*</span></label>
                        <div class="relative mt-2">
                            <input id="senha" name="senha" type="password" required autocomplete="new-password" minlength="8"
                                   class="w-full rounded-2xl border border-white/10 bg-slate-900/70 px-4 py-3 pr-12 text-slate-100 outline-none ring-amber-400/40 focus:ring-2 transition" />
                            <button type="button" onclick="toggleSenha('senha','icone-senha')"
                                    class="absolute right-4 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-200 transition">
                                <i id="icone-senha" class="fa-regular fa-eye text-sm"></i>
                            </button>
                        </div>
                        <p class="mt-1 text-xs text-slate-500">Min. 8 caracteres, 1 maiuscula, 1 numero, 1 especial</p>
                    </div>

                    <!-- Confirmar Senha -->
                    <div>
                        <label class="text-sm text-slate-300" for="confirmarSenha">Confirmar senha <span class="text-rose-400">*</span></label>
                        <div class="relative mt-2">
                            <input id="confirmarSenha" name="confirmarSenha" type="password" required autocomplete="new-password"
                                   class="w-full rounded-2xl border border-white/10 bg-slate-900/70 px-4 py-3 pr-12 text-slate-100 outline-none ring-amber-400/40 focus:ring-2 transition" />
                            <button type="button" onclick="toggleSenha('confirmarSenha','icone-conf')"
                                    class="absolute right-4 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-200 transition">
                                <i id="icone-conf" class="fa-regular fa-eye text-sm"></i>
                            </button>
                        </div>
                    </div>

                    <!-- Consentimento LGPD -->
                    <div class="rounded-2xl border border-white/10 bg-slate-900/50 p-4">
                        <label class="flex items-start gap-3 cursor-pointer">
                            <input id="consentimento" name="consentimento" type="checkbox" required
                                   class="mt-0.5 h-4 w-4 shrink-0 rounded border-slate-600 bg-slate-800 accent-amber-400" />
                            <span class="text-xs text-slate-300 leading-relaxed">
                                Li e aceito a
                                <a href="${pageContext.request.contextPath}/privacidade" target="_blank"
                                   class="text-amber-300 underline hover:text-amber-200">Política de Privacidade</a>
                                e consinto com o tratamento dos meus dados pessoais (nome, CPF, telefone e e-mail)
                                para fins de agendamento de serviços na oficina, conforme a
                                <strong class="text-slate-200">Lei 13.709/2018 (LGPD)</strong>.
                            </span>
                        </label>
                    </div>

                    <button type="submit"
                            class="w-full rounded-2xl bg-amber-400 px-4 py-3 text-sm font-semibold text-slate-900 transition hover:bg-amber-300">
                        <i class="fa-solid fa-user-check mr-2"></i>Criar conta
                    </button>
                </form>

                <div class="mt-6 flex items-center justify-between text-sm">
                    <span class="text-slate-400">Ja tem cadastro?</span>
                    <a class="text-emerald-300 font-medium transition hover:text-emerald-200" href="${pageContext.request.contextPath}/login">
                        <i class="fa-solid fa-arrow-left mr-1"></i>Voltar para login
                    </a>
                </div>

                <div class="mt-6 flex items-center gap-2 rounded-2xl border border-white/5 bg-slate-900/40 px-4 py-3 text-xs text-slate-500">
                    <i class="fa-solid fa-shield-halved text-emerald-400"></i>
                    Seus dados sao protegidos com criptografia e nao sao compartilhados.
                </div>
            </section>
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