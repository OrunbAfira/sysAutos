<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="role" value="${not empty usuarioRole ? usuarioRole : role}" />
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Dashboard - Oficina Mecanica</title>

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet" />

    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        display: ['"Space Grotesk"', 'ui-sans-serif', 'system-ui'],
                        body: ['"Space Grotesk"', 'ui-sans-serif', 'system-ui']
                    },
                    keyframes: {
                        fadeUp: {
                            '0%': { opacity: '0', transform: 'translateY(10px)' },
                            '100%': { opacity: '1', transform: 'translateY(0)' }
                        },
                        shimmer: {
                            '0%': { transform: 'translateX(-60%)' },
                            '100%': { transform: 'translateX(160%)' }
                        }
                    },
                    animation: {
                        fadeUp: 'fadeUp 700ms cubic-bezier(.2,.8,.2,1) both',
                        shimmer: 'shimmer 2.4s linear infinite'
                    }
                }
            }
        }
    </script>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" referrerpolicy="no-referrer" />
</head>

<body class="min-h-screen bg-zinc-950 text-zinc-100 font-body">
    <div class="relative isolate overflow-hidden">
        <div class="absolute inset-0 -z-10 bg-[radial-gradient(1200px_circle_at_12%_12%,rgba(34,211,238,0.14),transparent_55%),radial-gradient(900px_circle_at_88%_18%,rgba(251,146,60,0.10),transparent_52%),radial-gradient(800px_circle_at_55%_92%,rgba(99,102,241,0.06),transparent_55%)]"></div>
        <div class="absolute inset-x-0 top-0 -z-10 h-24 bg-gradient-to-b from-zinc-950/90 to-transparent"></div>

        <div class="mx-auto max-w-7xl px-6 py-10 lg:py-12">
            <header class="flex flex-col gap-4 sm:flex-row sm:items-end sm:justify-between">
                <div>
                    <p class="text-xs uppercase tracking-[0.32em] text-zinc-500">Oficina Mecanica</p>
                    <h1 class="mt-3 text-3xl font-semibold tracking-tight text-white sm:text-4xl font-display">Dashboard</h1>
                    <p class="mt-2 max-w-2xl text-sm text-zinc-300">
                        Bem-vindo, <span class="font-medium text-zinc-200">${usuario}</span>.
                        Gerencie agenda, servicos e clientes em um painel Bento.
                    </p>
                </div>

                <div class="flex items-center gap-3">
                    <span class="inline-flex items-center gap-2 rounded-full border border-zinc-800 bg-zinc-900/70 px-3 py-1.5 text-xs text-zinc-200">
                        <span class="h-1.5 w-1.5 rounded-full bg-emerald-400"></span>
                        Perfil: <span class="font-semibold">${role}</span>
                    </span>
                    <a href="${pageContext.request.contextPath}/logout" class="inline-flex items-center gap-2 rounded-full border border-zinc-800 bg-zinc-900/60 px-4 py-2 text-xs font-semibold text-zinc-200 transition hover:bg-zinc-900">
                        <i class="fa-solid fa-arrow-right-from-bracket text-zinc-400"></i>
                        Sair
                    </a>
                </div>
            </header>

            <!-- Avisos de agendamento -->
            <c:if test="${not empty sessionScope.agendamento_sucesso}">
                <div class="mt-4 rounded-2xl border border-emerald-400/30 bg-emerald-500/10 px-5 py-3 text-sm text-emerald-200">
                    <i class="fa-solid fa-circle-check mr-2"></i>${sessionScope.agendamento_sucesso}
                </div>
                <c:remove var="agendamento_sucesso" scope="session" />
            </c:if>
            <c:if test="${not empty sessionScope.agendamento_erro}">
                <div class="mt-4 rounded-2xl border border-rose-400/30 bg-rose-500/10 px-5 py-3 text-sm text-rose-200">
                    <i class="fa-solid fa-circle-xmark mr-2"></i>${sessionScope.agendamento_erro}
                </div>
                <c:remove var="agendamento_erro" scope="session" />
            </c:if>

            <div class="mt-8 grid grid-cols-1 gap-6 lg:grid-cols-3">
                <!-- BLOCO A: Agenda de Servicos -->
                <section class="lg:col-span-2 rounded-2xl border border-zinc-800 bg-zinc-900/60 shadow-[0_0_0_1px_rgba(255,255,255,0.03),0_30px_80px_rgba(0,0,0,0.55)] backdrop-blur animate-fadeUp">
                    <div class="flex flex-col gap-3 border-b border-zinc-800 px-6 py-5 sm:flex-row sm:items-center sm:justify-between">
                        <div>
                            <h2 class="text-lg font-semibold tracking-tight text-white">Controle de Agenda</h2>
                            <p class="mt-1 text-sm text-zinc-400">Acompanhe e ajuste os agendamentos com rapidez.</p>
                        </div>
                        <div class="flex items-center gap-2">
                            <span class="inline-flex items-center gap-2 rounded-full border border-zinc-800 bg-zinc-950/40 px-3 py-1.5 text-xs text-zinc-300">
                                <i class="fa-regular fa-calendar text-zinc-400"></i>
                                ${agTotal} registros
                            </span>
                        </div>
                    </div>

                    <div class="px-6 py-5">
                        <div class="overflow-hidden rounded-2xl border border-zinc-800 bg-zinc-950/30">
                            <div class="overflow-x-auto">
                                <table class="min-w-full divide-y divide-zinc-800">
                                    <thead class="bg-zinc-950/40">
                                        <tr class="text-left text-[11px] font-semibold uppercase tracking-[0.24em] text-zinc-500">
                                            <th class="px-5 py-3 whitespace-nowrap">Data</th>
                                            <th class="px-5 py-3 whitespace-nowrap">Hora</th>
                                            <th class="px-5 py-3 whitespace-nowrap">Servico</th>
                                            <th class="px-5 py-3 whitespace-nowrap">Veiculo</th>
                                            <c:if test="${role == 'GESTOR'}">
                                                <th class="px-5 py-3 whitespace-nowrap">Cliente</th>
                                            </c:if>
                                            <th class="px-5 py-3 whitespace-nowrap">Status</th>
                                            <th class="px-5 py-3 text-right whitespace-nowrap">Acoes</th>
                                        </tr>
                                    </thead>
                                    <tbody class="divide-y divide-zinc-800/80">
                                        <c:choose>
                                            <c:when test="${empty listaAgendamentos}">
                                                <tr>
                                                    <td colspan="7" class="px-5 py-10 text-center">
                                                        <div class="mx-auto flex h-12 w-12 items-center justify-center rounded-2xl border border-zinc-800 bg-zinc-900/60">
                                                            <i class="fa-regular fa-clock text-zinc-400"></i>
                                                        </div>
                                                        <p class="mt-4 text-sm font-semibold text-zinc-200">Nenhum agendamento encontrado</p>
                                                        <p class="mt-1 text-sm text-zinc-500">Quando houver novos horarios, eles aparecem aqui.</p>
                                                    </td>
                                                </tr>
                                            </c:when>
                                            <c:otherwise>
                                                <c:forEach var="ag" items="${listaAgendamentos}">
                                                    <tr class="hover:bg-zinc-950/40 transition">
                                                        <td class="px-5 py-4 whitespace-nowrap">
                                                            <p class="text-sm font-medium text-zinc-200">${ag.data}</p>
                                                        </td>
                                                        <td class="px-5 py-4 whitespace-nowrap">
                                                            <p class="text-sm text-zinc-300">${ag.hora}</p>
                                                        </td>
                                                        <td class="px-5 py-4">
                                                            <p class="text-sm text-zinc-200">${ag.servicoNome}</p>
                                                            <p class="text-xs text-zinc-500">${ag.duracaoHoras}h</p>
                                                        </td>
                                                        <td class="px-5 py-4">
                                                            <c:choose>
                                                                <c:when test="${not empty ag.veiculoDescricao}">
                                                                    <p class="text-sm text-zinc-200">${ag.veiculoDescricao}</p>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <span class="text-xs text-zinc-600">—</span>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </td>
                                                        <c:if test="${role == 'GESTOR'}">
                                                            <td class="px-5 py-4">
                                                                <p class="text-sm text-zinc-300">${ag.emailCliente}</p>
                                                            </td>
                                                        </c:if>
                                                        <td class="px-5 py-4 whitespace-nowrap">
                                                            <c:choose>
                                                                <c:when test="${ag.status == 'CONFIRMADO'}">
                                                                    <span class="inline-flex items-center gap-1.5 rounded-full border border-emerald-400/25 bg-emerald-400/10 px-3 py-1 text-xs font-semibold text-emerald-200">
                                                                        <span class="h-1.5 w-1.5 rounded-full bg-emerald-400"></span>
                                                                        Confirmado
                                                                    </span>
                                                                </c:when>
                                                                <c:when test="${ag.status == 'CANCELADO'}">
                                                                    <span class="inline-flex items-center gap-1.5 rounded-full border border-rose-400/25 bg-rose-400/10 px-3 py-1 text-xs font-semibold text-rose-200">
                                                                        <span class="h-1.5 w-1.5 rounded-full bg-rose-400"></span>
                                                                        Cancelado
                                                                    </span>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <span class="inline-flex items-center gap-1.5 rounded-full border border-amber-300/25 bg-amber-300/10 px-3 py-1 text-xs font-semibold text-amber-200">
                                                                        <span class="h-1.5 w-1.5 rounded-full bg-amber-300"></span>
                                                                        Pendente
                                                                    </span>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </td>
                                                        <td class="px-5 py-4">
                                                            <div class="flex items-center justify-end gap-2">
                                                                <c:choose>
                                                                    <c:when test="${ag.status == 'CONFIRMADO' or ag.status == 'PENDENTE'}">
                                                                        <button type="button"
                                                                                onclick="abrirReagendar('${ag.id}','${ag.duracaoHoras}')"
                                                                                class="inline-flex h-9 w-9 items-center justify-center rounded-xl border border-indigo-400/30 bg-indigo-500/10 text-indigo-200 transition hover:bg-indigo-500/20"
                                                                                title="Reagendar">
                                                                            <i class="fa-regular fa-calendar-pen text-xs"></i>
                                                                        </button>
                                                                        <button type="button"
                                                                                onclick="confirmarCancelamento('${ag.id}', '${ag.servicoNome}', '${ag.data}', '${ag.hora}')"
                                                                                class="inline-flex h-9 w-9 items-center justify-center rounded-xl border border-rose-400/30 bg-rose-500/10 text-rose-200 transition hover:bg-rose-500/20"
                                                                                title="Cancelar">
                                                                            <i class="fa-regular fa-circle-xmark text-xs"></i>
                                                                        </button>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span class="text-xs text-zinc-600">—</span>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </div>
                                                            <form id="form-cancel-${ag.id}" method="post"
                                                                  action="${pageContext.request.contextPath}/agendamentos" style="display:none">
                                                                <input type="hidden" name="_method" value="CANCEL" />
                                                                <input type="hidden" name="id"      value="${ag.id}" />
                                                            </form>
                                                            <form id="form-reag-${ag.id}" method="post"
                                                                  action="${pageContext.request.contextPath}/agendamentos" style="display:none">
                                                                <input type="hidden" name="_method" value="REAGENDAR" />
                                                                <input type="hidden" name="id"      value="${ag.id}" />
                                                                <input type="hidden" name="dataHora" />
                                                            </form>
                                                        </td>
                                                    </tr>
                                                </c:forEach>
                                            </c:otherwise>
                                        </c:choose>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>

                    <%-- Paginacao --%>
                    <c:if test="${agTotalPages > 1}">
                    <div class="flex items-center justify-between border-t border-zinc-800 px-6 py-4">
                        <p class="text-xs text-zinc-500">
                            Exibindo <span class="text-zinc-300">${agFrom}–${agTo}</span> de <span class="text-zinc-300">${agTotal}</span> registros
                        </p>
                        <div class="flex items-center gap-1">
                            <c:choose>
                                <c:when test="${agPage > 0}">
                                    <a href="${pageContext.request.contextPath}/dashboard?agPage=${agPage - 1}"
                                       class="inline-flex h-8 w-8 items-center justify-center rounded-xl border border-zinc-700 bg-zinc-800 text-zinc-300 hover:bg-zinc-700 transition text-sm">&#8249;</a>
                                </c:when>
                                <c:otherwise>
                                    <span class="inline-flex h-8 w-8 items-center justify-center rounded-xl border border-zinc-800 text-zinc-700 text-sm cursor-not-allowed">&#8249;</span>
                                </c:otherwise>
                            </c:choose>

                            <c:forEach var="p" begin="0" end="${agTotalPages - 1}">
                                <c:choose>
                                    <c:when test="${p == agPage}">
                                        <span class="inline-flex h-8 w-8 items-center justify-center rounded-xl bg-indigo-500 text-white text-xs font-semibold">${p + 1}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="${pageContext.request.contextPath}/dashboard?agPage=${p}"
                                           class="inline-flex h-8 w-8 items-center justify-center rounded-xl border border-zinc-700 bg-zinc-800 text-zinc-400 hover:bg-zinc-700 transition text-xs">${p + 1}</a>
                                    </c:otherwise>
                                </c:choose>
                            </c:forEach>

                            <c:choose>
                                <c:when test="${agPage < agTotalPages - 1}">
                                    <a href="${pageContext.request.contextPath}/dashboard?agPage=${agPage + 1}"
                                       class="inline-flex h-8 w-8 items-center justify-center rounded-xl border border-zinc-700 bg-zinc-800 text-zinc-300 hover:bg-zinc-700 transition text-sm">&#8250;</a>
                                </c:when>
                                <c:otherwise>
                                    <span class="inline-flex h-8 w-8 items-center justify-center rounded-xl border border-zinc-800 text-zinc-700 text-sm cursor-not-allowed">&#8250;</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                    </c:if>

                </section>

                <!-- BLOCO B: Tipos de Servico -->
                <section class="lg:col-span-1 rounded-2xl border border-zinc-800 bg-zinc-900/60 shadow-[0_0_0_1px_rgba(255,255,255,0.03),0_30px_80px_rgba(0,0,0,0.55)] backdrop-blur animate-fadeUp">
                    <div class="border-b border-zinc-800 px-6 py-5">
                        <div class="flex items-start justify-between gap-4">
                            <div>
                                <h2 class="text-lg font-semibold tracking-tight text-white">Catalogo de Servicos</h2>
                                <p class="mt-1 text-sm text-zinc-400">Escolha o tipo de servico e tome a proxima acao.</p>
                            </div>
                            <span class="inline-flex items-center gap-2 rounded-full border border-zinc-800 bg-zinc-950/40 px-3 py-1.5 text-xs text-zinc-300">
                                <i class="fa-solid fa-screwdriver-wrench text-zinc-400"></i>
                                ${empty listaServicos ? 0 : listaServicos.size()} itens
                            </span>
                        </div>

                        <c:if test="${role == 'GESTOR'}">
                            <form class="mt-5 rounded-2xl border border-zinc-800 bg-zinc-950/30 p-4" method="post" action="${pageContext.request.contextPath}/servicos">
                                <p class="text-xs font-semibold uppercase tracking-[0.24em] text-zinc-500">Novo Servico</p>
                                <div class="mt-3 space-y-3">
                                    <input name="nome" type="text" placeholder="Nome" required
                                           class="w-full rounded-2xl border border-zinc-800 bg-zinc-900/70 px-4 py-2.5 text-sm text-zinc-100 outline-none ring-emerald-400/30 focus:ring-2" />
                                    <textarea name="descricao" rows="2" placeholder="Descricao detalhada" required
                                              class="w-full resize-none rounded-2xl border border-zinc-800 bg-zinc-900/70 px-4 py-2.5 text-sm text-zinc-100 outline-none ring-emerald-400/30 focus:ring-2"></textarea>
                                    <div class="flex items-center gap-3">
                                        <input name="preco" type="number" step="0.01" min="0" placeholder="Preco (R$)" required
                                               class="w-full rounded-2xl border border-zinc-800 bg-zinc-900/70 px-4 py-2.5 text-sm text-zinc-100 outline-none ring-emerald-400/30 focus:ring-2" />
                                        <input name="duracaoHoras" type="number" min="1" max="24" placeholder="Duracao (h)" required
                                               class="w-32 rounded-2xl border border-zinc-800 bg-zinc-900/70 px-4 py-2.5 text-sm text-zinc-100 outline-none ring-emerald-400/30 focus:ring-2" />
                                        <button type="submit" class="inline-flex shrink-0 items-center justify-center rounded-2xl bg-emerald-400 px-4 py-2.5 text-sm font-semibold text-zinc-950 transition hover:bg-emerald-300">
                                            <i class="fa-solid fa-plus mr-2"></i>
                                            Criar
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </c:if>
                    </div>

                    <div class="px-6 py-5">
                        <div class="max-h-[34rem] space-y-4 overflow-y-auto pr-1 [scrollbar-width:thin]">
                            <c:choose>
                                <c:when test="${empty listaServicos}">
                                    <div class="rounded-2xl border border-zinc-800 bg-zinc-950/30 px-5 py-8 text-center">
                                        <div class="mx-auto flex h-12 w-12 items-center justify-center rounded-2xl border border-zinc-800 bg-zinc-900/60">
                                            <i class="fa-regular fa-folder-open text-zinc-400"></i>
                                        </div>
                                        <p class="mt-4 text-sm font-semibold text-zinc-200">Nenhum servico cadastrado</p>
                                        <p class="mt-1 text-sm text-zinc-500">Cadastre no formulario ou aguarde carregamento do catalogo.</p>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="srv" items="${listaServicos}">
                                        <article class="group rounded-2xl border border-zinc-800 bg-zinc-950/30 p-5 transition hover:bg-zinc-950/40">
                                            <div class="flex items-start justify-between gap-4">
                                                <div>
                                                    <h3 class="text-base font-semibold tracking-tight text-white">${srv.nome}</h3>
                                                    <p class="mt-2 text-sm leading-relaxed text-zinc-400">${srv.descricao}</p>
                                                    <span class="mt-2 inline-flex items-center gap-1 rounded-full border border-indigo-400/20 bg-indigo-400/10 px-2.5 py-0.5 text-xs text-indigo-300">
                                                        <i class="fa-regular fa-clock"></i> ${srv.duracaoHoras}h
                                                    </span>
                                                </div>
                                                <div class="text-right">
                                                    <p class="text-xs uppercase tracking-[0.24em] text-zinc-500">Preco</p>
                                                    <p class="mt-1 text-lg font-semibold text-amber-200">R$ ${srv.preco}</p>
                                                </div>
                                            </div>

                                            <c:if test="${role == 'CLIENTE'}">
                                                <form class="mt-4 rounded-2xl border border-zinc-800 bg-zinc-900/40 p-4"
                                                      method="post" action="${pageContext.request.contextPath}/agendamentos">
                                                    <input type="hidden" name="servicoId"        value="${srv.id}" />
                                                    <input type="hidden" name="servicoNome"      value="${srv.nome}" />
                                                    <input type="hidden" name="duracaoHoras"     value="${srv.duracaoHoras}" />
                                                    <input type="hidden" name="veiculoId"        value="" />
                                                    <input type="hidden" name="veiculoDescricao" value="" />
                                                    <div class="flex flex-col gap-3">
                                                        <label class="text-xs font-semibold uppercase tracking-[0.24em] text-zinc-500">Veiculo</label>
                                                        <c:choose>
                                                            <c:when test="${empty meusVeiculos}">
                                                                <p class="text-xs text-zinc-500 italic">Nenhum veiculo cadastrado. <a href="#" data-modal-target="modal-novo-veiculo" class="text-amber-300 hover:underline">Cadastre um veiculo</a> antes de agendar.</p>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <select onchange="selecionarVeiculo(this)"
                                                                        class="w-full rounded-2xl border border-zinc-700 bg-zinc-800 px-4 py-2.5 text-sm text-zinc-100 outline-none focus:ring-2 focus:ring-amber-300/40">
                                                                    <option value="">Selecione o veiculo</option>
                                                                    <c:forEach var="vei" items="${meusVeiculos}">
                                                                        <option value="${vei.id}" data-desc="${vei.descricao}">${vei.descricao}</option>
                                                                    </c:forEach>
                                                                </select>
                                                            </c:otherwise>
                                                        </c:choose>
                                                        <label class="text-xs font-semibold uppercase tracking-[0.24em] text-zinc-500">Data e horario</label>
                                                        <input type="hidden" name="dataHora" />
                                                        <button type="button"
                                                                onclick="abrirCalendario(this.closest('form'), ${srv.duracaoHoras})"
                                                                class="flex items-center gap-2 rounded-2xl border border-zinc-700 bg-zinc-950/40 px-4 py-2.5 text-sm text-zinc-400 hover:border-zinc-500 transition text-left">
                                                            <i class="fa-regular fa-calendar text-zinc-500"></i>
                                                            <span class="data-display">Selecionar data e horario</span>
                                                        </button>
                                                        <button type="submit" class="inline-flex items-center justify-center rounded-2xl bg-amber-300 px-4 py-2.5 text-sm font-semibold text-zinc-950 transition hover:bg-amber-200">
                                                            <i class="fa-regular fa-calendar-check mr-2"></i>
                                                            Agendar
                                                        </button>
                                                    </div>
                                                </form>
                                            </c:if>

                                            <c:if test="${role == 'GESTOR'}">
                                                <div class="mt-4 flex items-center justify-end gap-2">
                                                    <a href="#" class="inline-flex items-center gap-2 rounded-full border border-zinc-800 bg-zinc-900/60 px-4 py-2 text-xs font-semibold text-zinc-200 transition hover:bg-zinc-900">
                                                        <i class="fa-regular fa-pen-to-square text-zinc-400"></i>
                                                        Editar
                                                    </a>
                                                    <form method="post" action="${pageContext.request.contextPath}/servicos" style="display:inline;">
                                                        <input type="hidden" name="_method" value="DELETE" />
                                                        <input type="hidden" name="id" value="${srv.id}" />
                                                        <button type="submit" class="inline-flex items-center gap-2 rounded-full border border-zinc-800 bg-zinc-900/60 px-4 py-2 text-xs font-semibold text-zinc-200 transition hover:border-rose-400/30 hover:bg-rose-500/10 hover:text-rose-200">
                                                            <i class="fa-regular fa-trash-can"></i>
                                                            Remover
                                                        </button>
                                                    </form>
                                                </div>
                                            </c:if>
                                        </article>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </section>

                <!-- BLOCO E: Agenda Operacional (apenas Gestor) -->
                <c:if test="${role == 'GESTOR'}">
                <section class="lg:col-span-3 rounded-2xl border border-zinc-800 bg-zinc-900/60 shadow-[0_0_0_1px_rgba(255,255,255,0.03),0_30px_80px_rgba(0,0,0,0.55)] backdrop-blur animate-fadeUp">

                    <%-- Cabecalho com navegacao --%>
                    <div class="flex flex-col gap-4 border-b border-zinc-800 px-6 py-5 sm:flex-row sm:items-center sm:justify-between">
                        <div>
                            <h2 class="text-lg font-semibold tracking-tight text-white">Agenda Operacional</h2>
                            <p class="mt-1 text-sm text-zinc-400">Visualize os agendamentos por dia ou semana.</p>
                        </div>
                        <div class="flex flex-wrap items-center gap-2">
                            <%-- Toggle Diaria / Semanal --%>
                            <div class="flex rounded-xl border border-zinc-800 bg-zinc-950/40 p-1 gap-1">
                                <a href="${pageContext.request.contextPath}/dashboard?agendaView=diaria&agendaDate=${agendaDateStr}"
                                   class="rounded-lg px-4 py-1.5 text-xs font-semibold transition ${agendaView == 'diaria' ? 'bg-indigo-500 text-white' : 'text-zinc-400 hover:text-zinc-200'}">
                                    Diaria
                                </a>
                                <a href="${pageContext.request.contextPath}/dashboard?agendaView=semanal&agendaDate=${agendaDateStr}"
                                   class="rounded-lg px-4 py-1.5 text-xs font-semibold transition ${agendaView == 'semanal' ? 'bg-indigo-500 text-white' : 'text-zinc-400 hover:text-zinc-200'}">
                                    Semanal
                                </a>
                            </div>
                            <%-- Hoje --%>
                            <a href="${agendaTodayUrl}"
                               class="rounded-xl border border-zinc-700 bg-zinc-800 px-3 py-1.5 text-xs font-semibold text-zinc-300 hover:bg-zinc-700 transition">
                                Hoje
                            </a>
                            <%-- Prev / Label / Next --%>
                            <div class="flex items-center gap-1">
                                <a href="${agendaPrevUrl}"
                                   class="h-8 w-8 rounded-xl border border-zinc-700 bg-zinc-800 text-zinc-300 hover:bg-zinc-700 flex items-center justify-center transition text-lg">&#8249;</a>
                                <span class="min-w-[200px] text-center text-sm font-medium text-zinc-200 px-2">${agendaLabel}</span>
                                <a href="${agendaNextUrl}"
                                   class="h-8 w-8 rounded-xl border border-zinc-700 bg-zinc-800 text-zinc-300 hover:bg-zinc-700 flex items-center justify-center transition text-lg">&#8250;</a>
                            </div>
                        </div>
                    </div>

                    <%-- VISAO DIARIA --%>
                    <c:if test="${agendaView == 'diaria'}">
                    <div class="px-6 py-5">
                        <c:choose>
                            <c:when test="${empty agendaDiaLista}">
                                <div class="flex flex-col items-center py-12 text-center">
                                    <i class="fa-regular fa-calendar text-zinc-700 text-4xl mb-4"></i>
                                    <p class="text-sm text-zinc-500">Nenhum agendamento para este dia.</p>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="space-y-3">
                                    <c:forEach var="ag" items="${agendaDiaLista}">
                                        <div class="rounded-xl border px-4 py-3
                                            ${ag.status == 'CONFIRMADO' ? 'border-emerald-400/30 bg-emerald-500/10' : 'border-amber-300/30 bg-amber-400/10'}">
                                            <div class="flex flex-wrap items-start justify-between gap-2">
                                                <div>
                                                    <p class="text-sm font-semibold ${ag.status == 'CONFIRMADO' ? 'text-emerald-200' : 'text-amber-200'}">
                                                        ${ag.hora} &bull; ${ag.servicoNome}
                                                        <span class="text-xs font-normal opacity-60">(${ag.duracaoHoras}h)</span>
                                                    </p>
                                                    <p class="text-xs text-zinc-400 mt-0.5">${ag.emailCliente}</p>
                                                    <c:if test="${not empty ag.veiculoDescricao}">
                                                        <p class="text-xs text-zinc-500 mt-0.5">${ag.veiculoDescricao}</p>
                                                    </c:if>
                                                </div>
                                                <span class="inline-flex items-center gap-1.5 rounded-full border px-3 py-1 text-xs font-semibold
                                                    ${ag.status == 'CONFIRMADO' ? 'border-emerald-400/25 bg-emerald-400/10 text-emerald-200' : 'border-amber-300/25 bg-amber-300/10 text-amber-200'}">
                                                    <span class="h-1.5 w-1.5 rounded-full ${ag.status == 'CONFIRMADO' ? 'bg-emerald-400' : 'bg-amber-300'}"></span>
                                                    ${ag.status}
                                                </span>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    </c:if>

                    <%-- VISAO SEMANAL --%>
                    <c:if test="${agendaView == 'semanal'}">
                    <div class="px-6 py-5">
                        <div class="grid grid-cols-7 gap-2">
                            <c:forEach var="i" begin="0" end="6">
                                <c:set var="chave" value="${semanaChaves[i]}" />
                                <c:set var="label" value="${semanaLabels[i]}" />
                                <c:set var="ags"   value="${semanaMap[chave]}" />
                                <c:set var="hoje"  value="${agendaDateStr}" />
                                <div class="min-h-[150px] rounded-2xl border p-2
                                    ${chave == hoje ? 'border-indigo-500/50 bg-indigo-500/5' : 'border-zinc-800 bg-zinc-950/20'}">
                                    <p class="text-[11px] font-semibold uppercase tracking-wide mb-2
                                        ${chave == hoje ? 'text-indigo-300' : 'text-zinc-500'}">${label}</p>
                                    <c:choose>
                                        <c:when test="${empty ags}">
                                            <p class="text-[10px] text-zinc-700 text-center mt-6">sem agend.</p>
                                        </c:when>
                                        <c:otherwise>
                                            <c:forEach var="ag" items="${ags}">
                                                <div class="rounded-lg border px-2 py-1.5 mb-1
                                                    ${ag.status == 'CONFIRMADO' ? 'border-emerald-400/30 bg-emerald-500/10 text-emerald-200' : 'border-amber-300/30 bg-amber-400/10 text-amber-200'}">
                                                    <p class="text-[11px] font-semibold leading-tight">${ag.hora} ${ag.servicoNome}</p>
                                                    <p class="text-[10px] opacity-60 truncate">${ag.emailCliente}</p>
                                                </div>
                                            </c:forEach>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                    </c:if>

                </section>
                </c:if>

                <!-- BLOCO A2: Meus Veiculos (apenas Cliente) -->
                <c:if test="${role == 'CLIENTE'}">
                <section class="lg:col-span-2 rounded-2xl border border-zinc-800 bg-zinc-900/60 shadow-[0_0_0_1px_rgba(255,255,255,0.03),0_30px_80px_rgba(0,0,0,0.55)] backdrop-blur animate-fadeUp">
                    <div class="flex flex-col gap-3 border-b border-zinc-800 px-6 py-5 sm:flex-row sm:items-center sm:justify-between">
                        <div>
                            <h2 class="text-lg font-semibold tracking-tight text-white">Meus Veiculos</h2>
                            <p class="mt-1 text-sm text-zinc-400">Gerencie os veiculos vinculados ao seu perfil.</p>
                        </div>
                        <button type="button" data-modal-target="modal-novo-veiculo"
                                class="inline-flex items-center gap-2 rounded-full border border-amber-300/30 bg-amber-300/10 px-4 py-2 text-xs font-semibold text-amber-100 transition hover:bg-amber-300/20">
                            <i class="fa-solid fa-plus"></i>
                            Cadastrar Veiculo
                        </button>
                    </div>
                    <div class="px-6 py-5">
                        <c:choose>
                            <c:when test="${empty meusVeiculos}">
                                <div class="flex flex-col items-center py-8 text-center">
                                    <div class="flex h-12 w-12 items-center justify-center rounded-2xl border border-zinc-800 bg-zinc-900/60">
                                        <i class="fa-solid fa-car text-zinc-400"></i>
                                    </div>
                                    <p class="mt-4 text-sm font-semibold text-zinc-200">Nenhum veiculo cadastrado</p>
                                    <p class="mt-1 text-sm text-zinc-500">Clique em "Cadastrar Veiculo" para adicionar.</p>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="grid gap-3 sm:grid-cols-2">
                                    <c:forEach var="vei" items="${meusVeiculos}">
                                        <div class="flex items-center justify-between rounded-2xl border border-zinc-800 bg-zinc-950/40 px-4 py-3">
                                            <div class="flex items-center gap-3">
                                                <div class="flex h-10 w-10 items-center justify-center rounded-xl border border-zinc-800 bg-zinc-900/60">
                                                    <i class="fa-solid fa-car text-amber-300"></i>
                                                </div>
                                                <div>
                                                    <p class="text-sm font-semibold text-zinc-100">${vei.marca} ${vei.modelo}</p>
                                                    <p class="text-xs text-zinc-400">${vei.placa} &bull; ${vei.ano} &bull; ${vei.cor}</p>
                                                </div>
                                            </div>
                                            <form method="post" action="${pageContext.request.contextPath}/veiculos" style="display:inline">
                                                <input type="hidden" name="_method" value="DELETE" />
                                                <input type="hidden" name="id" value="${vei.id}" />
                                                <button type="submit"
                                                        class="inline-flex h-8 w-8 items-center justify-center rounded-xl border border-rose-400/20 bg-rose-500/10 text-rose-300 hover:bg-rose-500/20 transition"
                                                        title="Remover veiculo">
                                                    <i class="fa-regular fa-trash-can text-xs"></i>
                                                </button>
                                            </form>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </section>
                </c:if>

                <!-- BLOCO C: Gestao de Clientes (apenas Gestor) -->
                <c:if test="${role == 'GESTOR'}">
                    <section class="lg:col-span-3 rounded-2xl border border-zinc-800 bg-zinc-900/60 shadow-[0_0_0_1px_rgba(255,255,255,0.03),0_30px_80px_rgba(0,0,0,0.55)] backdrop-blur animate-fadeUp">
                        <div class="flex flex-col gap-3 border-b border-zinc-800 px-6 py-5 sm:flex-row sm:items-center sm:justify-between">
                            <div>
                                <h2 class="text-lg font-semibold tracking-tight text-white">Gestao de Clientes e Veiculos</h2>
                                <p class="mt-1 text-sm text-zinc-400">Dados sensiveis aparecem mascarados por privacidade.</p>
                            </div>
                            <div class="flex items-center gap-3">
                                    <span class="inline-flex items-center gap-2 rounded-full border border-zinc-800 bg-zinc-950/40 px-3 py-1.5 text-xs text-zinc-300">
                                    <i class="fa-solid fa-users text-zinc-400"></i>
                                    ${empty listaClientes ? 0 : listaClientes.size()} clientes
                                </span>
                                <span class="inline-flex items-center gap-2 rounded-full border border-zinc-800 bg-zinc-950/40 px-3 py-1.5 text-xs text-zinc-300">
                                    <i class="fa-solid fa-shield-halved text-zinc-400"></i>
                                    Privacidade ativa
                                </span>
                            </div>
                        </div>

                        <div class="px-6 py-5">
                            <div class="overflow-hidden rounded-2xl border border-zinc-800 bg-zinc-950/30">
                                <div class="overflow-x-auto">
                                    <table class="min-w-full divide-y divide-zinc-800">
                                        <thead class="bg-zinc-950/40">
                                            <tr class="text-left text-[11px] font-semibold uppercase tracking-[0.24em] text-zinc-500">
                                                <th class="px-5 py-3">Nome</th>
                                                <th class="px-5 py-3">CPF</th>
                                                <th class="px-5 py-3">Telefone</th>
                                                <th class="px-5 py-3">E-mail</th>
                                                <th class="px-5 py-3">Veiculos</th>
                                                <th class="px-5 py-3 text-right">Acoes</th>
                                            </tr>
                                        </thead>
                                        <tbody class="divide-y divide-zinc-800/80">
                                            <c:choose>
                                                <c:when test="${empty listaClientes}">
                                                    <tr>
                                                        <td colspan="6" class="px-5 py-10 text-center">
                                                            <div class="mx-auto flex h-12 w-12 items-center justify-center rounded-2xl border border-zinc-800 bg-zinc-900/60">
                                                                <i class="fa-solid fa-users text-zinc-400"></i>
                                                            </div>
                                                            <p class="mt-4 text-sm font-semibold text-zinc-200">Nenhum cliente cadastrado</p>
                                                            <p class="mt-1 text-sm text-zinc-500">Clientes aparecerão aqui conforme se registrarem.</p>
                                                        </td>
                                                    </tr>
                                                </c:when>
                                                <c:otherwise>
                                                    <c:forEach var="cli" items="${listaClientes}">
                                                        <tr class="hover:bg-zinc-950/40 transition">
                                                            <td class="px-5 py-4">
                                                                <p class="text-sm font-medium text-zinc-200">${cli.nome}</p>
                                                                <p class="mt-0.5 text-xs text-zinc-500">Cliente</p>
                                                            </td>
                                                            <td class="px-5 py-4">
                                                                <span class="text-sm text-zinc-300">${cli.cpfMascarado}</span>
                                                                <p class="mt-0.5 text-xs text-zinc-500">Mascarado</p>
                                                            </td>
                                                            <td class="px-5 py-4">
                                                                <div class="flex items-center gap-2">
                                                                    <span class="text-sm text-zinc-300 tel-masked">${cli.telefoneMascarado}</span>
                                                                    <span class="text-sm text-zinc-300 tel-real hidden">${cli.telefoneFormatado}</span>
                                                                    <button type="button" onclick="toggleTel(this)" class="text-zinc-500 hover:text-zinc-300 transition">
                                                                        <i class="fa-regular fa-eye text-xs"></i>
                                                                    </button>
                                                                </div>
                                                                <p class="mt-0.5 text-xs text-zinc-500">Mascarado</p>
                                                            </td>
                                                            <td class="px-5 py-4">
                                                                <span class="text-sm text-zinc-300">${cli.emailMascarado}</span>
                                                                <p class="mt-0.5 text-xs text-zinc-500">Mascarado</p>
                                                            </td>
                                                            <td class="px-5 py-4">
                                                                <c:set var="veisCliente" value="${veiculosPorCliente[cli.email]}" />
                                                                <c:choose>
                                                                    <c:when test="${empty veisCliente}">
                                                                        <span class="text-xs text-zinc-600">Nenhum</span>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <div class="space-y-1">
                                                                            <c:forEach var="vei" items="${veisCliente}">
                                                                                <div class="inline-flex items-center gap-1.5 rounded-lg border border-zinc-700/50 bg-zinc-800/50 px-2 py-1">
                                                                                    <i class="fa-solid fa-car text-zinc-500 text-[10px]"></i>
                                                                                    <span class="text-xs text-zinc-300">${vei.marca} ${vei.modelo}</span>
                                                                                    <span class="text-[10px] text-zinc-600 font-mono">${vei.placaMascarada}</span>
                                                                                </div>
                                                                            </c:forEach>
                                                                        </div>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </td>
                                                            <td class="px-5 py-4">
                                                                <div class="flex items-center justify-end gap-2">
                                                                    <button type="button"
                                                                        onclick="abrirEditarCliente('${cli.id}','${cli.nome}')"
                                                                        class="inline-flex h-9 w-9 items-center justify-center rounded-xl border border-indigo-400/30 bg-indigo-500/10 text-indigo-200 transition hover:bg-indigo-500/20" aria-label="Editar">
                                                                        <i class="fa-regular fa-pen-to-square"></i>
                                                                    </button>
                                                                    <button type="button"
                                                                        onclick="confirmarDeletar('${cli.id}','${cli.nome}')"
                                                                        class="inline-flex h-9 w-9 items-center justify-center rounded-xl border border-rose-400/30 bg-rose-500/10 text-rose-200 transition hover:bg-rose-500/20" aria-label="Excluir">
                                                                        <i class="fa-regular fa-trash-can"></i>
                                                                    </button>
                                                                    <form id="form-del-${cli.id}" method="post" action="${pageContext.request.contextPath}/clientes" style="display:none;">
                                                                        <input type="hidden" name="_method" value="DELETE" />
                                                                        <input type="hidden" name="id" value="${cli.id}" />
                                                                    </form>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                    </c:forEach>
                                                </c:otherwise>
                                            </c:choose>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </section>

                <!-- BLOCO D: Horario de Funcionamento (apenas Gestor) -->
                <section class="lg:col-span-3 rounded-2xl border border-zinc-800 bg-zinc-900/60 shadow-[0_0_0_1px_rgba(255,255,255,0.03),0_30px_80px_rgba(0,0,0,0.55)] backdrop-blur animate-fadeUp">
                    <div class="flex items-center justify-between border-b border-zinc-800 px-6 py-5">
                        <div>
                            <h2 class="text-lg font-semibold tracking-tight text-white">Horario de Funcionamento</h2>
                            <p class="mt-1 text-sm text-zinc-400">Configure os dias e horarios de atendimento da oficina.</p>
                        </div>
                        <span class="inline-flex items-center gap-2 rounded-full border border-zinc-800 bg-zinc-950/40 px-3 py-1.5 text-xs text-zinc-300">
                            <i class="fa-regular fa-clock text-zinc-400"></i>
                            Horario ativo
                        </span>
                    </div>
                    <form method="post" action="${pageContext.request.contextPath}/horario" class="px-6 py-5 space-y-3">
                        <div class="overflow-hidden rounded-2xl border border-zinc-800">
                            <table class="min-w-full divide-y divide-zinc-800">
                                <thead class="bg-zinc-950/40">
                                    <tr class="text-left text-[11px] font-semibold uppercase tracking-[0.24em] text-zinc-500">
                                        <th class="px-4 py-3">Dia</th>
                                        <th class="px-4 py-3 text-center">Aberto</th>
                                        <th class="px-4 py-3">Abertura</th>
                                        <th class="px-4 py-3">Fechamento</th>
                                        <th class="px-4 py-3 text-center">Vagas/dia</th>
                                    </tr>
                                </thead>
                                <tbody class="divide-y divide-zinc-800/80">
                                    <c:forEach var="i" begin="0" end="6">
                                        <c:set var="dia" value="${horarioDias[i]}" />
                                        <c:set var="label" value="${horarioDiasLabel[i]}" />
                                        <c:set var="diaInfo" value="${horario[dia]}" />
                                        <tr class="hover:bg-zinc-950/30 transition">
                                            <td class="px-4 py-3 text-sm font-medium text-zinc-200">${label}</td>
                                            <td class="px-4 py-3 text-center">
                                                <input type="checkbox" name="aberto_${dia}" value="1"
                                                       ${diaInfo.aberto ? 'checked' : ''}
                                                       class="h-4 w-4 rounded accent-indigo-400 cursor-pointer"
                                                       onchange="toggleHorario(this, '${dia}')" />
                                            </td>
                                            <td class="px-4 py-3">
                                                <input type="time" name="abertura_${dia}" value="${diaInfo.abertura}"
                                                       id="abertura_${dia}"
                                                       ${diaInfo.aberto ? '' : 'disabled'}
                                                       class="rounded-xl border border-zinc-700 bg-zinc-800 px-3 py-1.5 text-sm text-zinc-100 outline-none focus:ring-2 focus:ring-indigo-400/40 disabled:opacity-40" />
                                            </td>
                                            <td class="px-4 py-3">
                                                <input type="time" name="fechamento_${dia}" value="${diaInfo.fechamento}"
                                                       id="fechamento_${dia}"
                                                       ${diaInfo.aberto ? '' : 'disabled'}
                                                       class="rounded-xl border border-zinc-700 bg-zinc-800 px-3 py-1.5 text-sm text-zinc-100 outline-none focus:ring-2 focus:ring-indigo-400/40 disabled:opacity-40" />
                                            </td>
                                            <td class="px-4 py-3 text-center">
                                                <input type="number" name="vagas_${dia}" value="${diaInfo.vagas}" min="1" max="999"
                                                       id="vagas_${dia}"
                                                       ${diaInfo.aberto ? '' : 'disabled'}
                                                       class="w-20 rounded-xl border border-zinc-700 bg-zinc-800 px-3 py-1.5 text-sm text-zinc-100 text-center outline-none focus:ring-2 focus:ring-indigo-400/40 disabled:opacity-40" />
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                        <div class="flex justify-end pt-2">
                            <button type="submit" class="rounded-full bg-indigo-400 px-5 py-2 text-sm font-semibold text-zinc-950 hover:bg-indigo-300">
                                Salvar horario
                            </button>
                        </div>
                    </form>
                </section>
                </c:if>
            </div>
        </div>
    </div>

    <!-- MODAIS (ocultos por padrao) -->
    <div id="modal-novo-servico" class="fixed inset-0 z-50 hidden items-center justify-center bg-black/50 px-6 py-10">
        <div class="w-full max-w-xl rounded-2xl border border-zinc-800 bg-zinc-900 p-6 shadow-2xl">
            <div class="flex items-center justify-between">
                <h3 class="text-lg font-semibold text-white">Novo Tipo de Servico</h3>
                <button type="button" class="text-zinc-400 hover:text-zinc-200" aria-label="Fechar">
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>
            <form class="mt-5 space-y-4">
                <input type="text" placeholder="Nome do servico" class="w-full rounded-2xl border border-zinc-700 bg-zinc-800 px-4 py-3 text-sm text-zinc-100 outline-none focus:ring-2 focus:ring-indigo-400/40" />
                <textarea rows="3" placeholder="Descricao detalhada" class="w-full resize-none rounded-2xl border border-zinc-700 bg-zinc-800 px-4 py-3 text-sm text-zinc-100 outline-none focus:ring-2 focus:ring-indigo-400/40"></textarea>
                <input type="number" step="0.01" min="0" placeholder="Preco" class="w-full rounded-2xl border border-zinc-700 bg-zinc-800 px-4 py-3 text-sm text-zinc-100 outline-none focus:ring-2 focus:ring-indigo-400/40" />
                <div class="flex justify-end gap-3 pt-2">
                    <button type="button" class="rounded-full border border-zinc-700 px-4 py-2 text-sm text-zinc-300 hover:bg-zinc-800">Cancelar</button>
                    <button type="submit" class="rounded-full bg-indigo-400 px-4 py-2 text-sm font-semibold text-zinc-950 hover:bg-indigo-300">Salvar</button>
                </div>
            </form>
        </div>
    </div>

    <div id="modal-novo-agendamento" class="fixed inset-0 z-50 hidden items-center justify-center bg-black/50 px-6 py-10">
        <div class="w-full max-w-xl rounded-2xl border border-zinc-800 bg-zinc-900 p-6 shadow-2xl">
            <div class="flex items-center justify-between">
                <h3 class="text-lg font-semibold text-white">Novo Agendamento</h3>
                <button type="button" class="text-zinc-400 hover:text-zinc-200" aria-label="Fechar">
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>
            <form class="mt-5 space-y-4">
                <select class="w-full rounded-2xl border border-zinc-700 bg-zinc-800 px-4 py-3 text-sm text-zinc-100 outline-none focus:ring-2 focus:ring-indigo-400/40">
                    <option>Selecione o servico</option>
                    <option>Troca de oleo</option>
                    <option>Revisao completa</option>
                    <option>Alinhamento e balanceamento</option>
                </select>
                <input type="datetime-local" class="w-full rounded-2xl border border-zinc-700 bg-zinc-800 px-4 py-3 text-sm text-zinc-100 outline-none focus:ring-2 focus:ring-indigo-400/40" />
                <div class="flex justify-end gap-3 pt-2">
                    <button type="button" class="rounded-full border border-zinc-700 px-4 py-2 text-sm text-zinc-300 hover:bg-zinc-800">Cancelar</button>
                    <button type="submit" class="rounded-full bg-indigo-400 px-4 py-2 text-sm font-semibold text-zinc-950 hover:bg-indigo-300">Salvar</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Modal Confirmar Cancelamento de Agendamento -->
    <div id="modal-cancel-ag" class="fixed inset-0 z-50 hidden items-center justify-center bg-black/60 px-6 py-10">
        <div class="w-full max-w-sm rounded-2xl border border-zinc-800 bg-zinc-900 p-6 shadow-2xl">
            <div class="flex h-12 w-12 items-center justify-center rounded-2xl border border-rose-400/30 bg-rose-500/10 mx-auto">
                <i class="fa-solid fa-calendar-xmark text-rose-300"></i>
            </div>
            <h3 class="mt-4 text-center text-base font-semibold text-white">Cancelar agendamento?</h3>
            <p class="mt-1 text-center text-sm text-zinc-400"><span id="cancel-ag-desc" class="font-medium text-zinc-200"></span></p>
            <p class="mt-2 text-center text-xs text-zinc-500">O horario sera liberado e esta acao nao pode ser desfeita.</p>
            <div class="mt-5 flex justify-center gap-3">
                <button type="button" onclick="fecharCancelamento()" class="rounded-full border border-zinc-700 px-5 py-2 text-sm text-zinc-300 hover:bg-zinc-800">Voltar</button>
                <button type="button" onclick="executarCancelamento()" class="rounded-full bg-rose-500 px-5 py-2 text-sm font-semibold text-white hover:bg-rose-400">Sim, cancelar</button>
            </div>
        </div>
    </div>

    <!-- Modal Confirmar Deletar Cliente -->
    <div id="modal-del-cliente" class="fixed inset-0 z-50 hidden items-center justify-center bg-black/60 px-6 py-10">
        <div class="w-full max-w-sm rounded-2xl border border-zinc-800 bg-zinc-900 p-6 shadow-2xl">
            <div class="flex h-12 w-12 items-center justify-center rounded-2xl border border-rose-400/30 bg-rose-500/10 mx-auto">
                <i class="fa-solid fa-triangle-exclamation text-rose-300"></i>
            </div>
            <h3 class="mt-4 text-center text-base font-semibold text-white">Excluir cliente?</h3>
            <p class="mt-1 text-center text-sm text-zinc-400">Tem certeza que deseja excluir <span id="del-cli-label" class="font-medium text-zinc-200"></span>? Esta acao nao pode ser desfeita.</p>
            <div class="mt-5 flex justify-center gap-3">
                <button type="button" onclick="fecharDeletar()" class="rounded-full border border-zinc-700 px-5 py-2 text-sm text-zinc-300 hover:bg-zinc-800">Cancelar</button>
                <button type="button" onclick="executarDeletar()" class="rounded-full bg-rose-500 px-5 py-2 text-sm font-semibold text-white hover:bg-rose-400">Sim, excluir</button>
            </div>
        </div>
    </div>

    <div id="modal-editar-cliente" class="fixed inset-0 z-50 hidden items-center justify-center bg-black/50 px-6 py-10">
        <div class="w-full max-w-lg rounded-2xl border border-zinc-800 bg-zinc-900 p-6 shadow-2xl">
            <div class="flex items-center justify-between">
                <div>
                    <h3 class="text-lg font-semibold text-white">Editar Cliente</h3>
                    <p class="mt-0.5 text-xs text-zinc-400">Editando: <span id="edit-cli-label" class="text-zinc-200 font-medium"></span></p>
                </div>
                <button type="button" class="text-zinc-400 hover:text-zinc-200" onclick="fecharEditarCliente()" aria-label="Fechar">
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>
            <p class="mt-3 text-xs text-zinc-500">Preencha apenas os campos que deseja substituir. Campos vazios nao serao alterados.</p>
            <form class="mt-4 space-y-4" method="post" action="${pageContext.request.contextPath}/clientes">
                <input type="hidden" name="_method" value="PUT" />
                <input type="hidden" name="id" id="edit-cli-id" />
                <div class="grid gap-4 sm:grid-cols-2">
                    <div class="sm:col-span-2">
                        <label class="mb-1 block text-xs text-zinc-400">Novo nome</label>
                        <input id="edit-cli-nome" name="nome" type="text" placeholder="Deixe vazio para manter" class="w-full rounded-2xl border border-zinc-700 bg-zinc-800 px-4 py-3 text-sm text-zinc-100 placeholder-zinc-600 outline-none focus:ring-2 focus:ring-indigo-400/40" />
                    </div>
                    <div>
                        <label class="mb-1 block text-xs text-zinc-400">Novo telefone</label>
                        <input id="edit-cli-telefone" name="telefone" type="text" placeholder="Deixe vazio para manter" class="w-full rounded-2xl border border-zinc-700 bg-zinc-800 px-4 py-3 text-sm text-zinc-100 placeholder-zinc-600 outline-none focus:ring-2 focus:ring-indigo-400/40" />
                    </div>
                    <div>
                        <label class="mb-1 block text-xs text-zinc-400">Novo e-mail</label>
                        <input id="edit-cli-email" name="email" type="email" placeholder="Deixe vazio para manter" class="w-full rounded-2xl border border-zinc-700 bg-zinc-800 px-4 py-3 text-sm text-zinc-100 placeholder-zinc-600 outline-none focus:ring-2 focus:ring-indigo-400/40" />
                    </div>
                </div>
                <div class="flex justify-end gap-3 pt-2">
                    <button type="button" class="rounded-full border border-zinc-700 px-4 py-2 text-sm text-zinc-300 hover:bg-zinc-800" onclick="fecharEditarCliente()">Cancelar</button>
                    <button type="submit" class="rounded-full bg-indigo-400 px-4 py-2 text-sm font-semibold text-zinc-950 hover:bg-indigo-300">Salvar</button>
                </div>
            </form>
        </div>
    </div>
    <!-- Modal Cadastrar Veiculo -->
    <div id="modal-novo-veiculo" class="fixed inset-0 z-50 hidden items-center justify-center bg-black/50 px-6 py-10">
        <div class="w-full max-w-lg rounded-2xl border border-zinc-800 bg-zinc-900 p-6 shadow-2xl">
            <div class="flex items-center justify-between">
                <h3 class="text-lg font-semibold text-white">Cadastrar Veiculo</h3>
                <button type="button" class="text-zinc-400 hover:text-zinc-200" aria-label="Fechar">
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>
            <form class="mt-5 space-y-4" method="post" action="${pageContext.request.contextPath}/veiculos">
                <div class="grid gap-4 sm:grid-cols-2">
                    <div>
                        <label class="text-xs text-zinc-400">Marca *</label>
                        <input name="marca" type="text" placeholder="Ex: Toyota" required
                               class="mt-1 w-full rounded-2xl border border-zinc-700 bg-zinc-800 px-4 py-2.5 text-sm text-zinc-100 outline-none focus:ring-2 focus:ring-amber-300/40" />
                    </div>
                    <div>
                        <label class="text-xs text-zinc-400">Modelo *</label>
                        <input name="modelo" type="text" placeholder="Ex: Corolla" required
                               class="mt-1 w-full rounded-2xl border border-zinc-700 bg-zinc-800 px-4 py-2.5 text-sm text-zinc-100 outline-none focus:ring-2 focus:ring-amber-300/40" />
                    </div>
                    <div>
                        <label class="text-xs text-zinc-400">Ano</label>
                        <input name="ano" type="number" placeholder="Ex: 2022" min="1960" max="2030"
                               class="mt-1 w-full rounded-2xl border border-zinc-700 bg-zinc-800 px-4 py-2.5 text-sm text-zinc-100 outline-none focus:ring-2 focus:ring-amber-300/40" />
                    </div>
                    <div>
                        <label class="text-xs text-zinc-400">Placa</label>
                        <input name="placa" type="text" placeholder="Ex: ABC1D23"
                               class="mt-1 w-full rounded-2xl border border-zinc-700 bg-zinc-800 px-4 py-2.5 text-sm text-zinc-100 outline-none focus:ring-2 focus:ring-amber-300/40" />
                    </div>
                    <div class="sm:col-span-2">
                        <label class="text-xs text-zinc-400">Cor</label>
                        <input name="cor" type="text" placeholder="Ex: Prata"
                               class="mt-1 w-full rounded-2xl border border-zinc-700 bg-zinc-800 px-4 py-2.5 text-sm text-zinc-100 outline-none focus:ring-2 focus:ring-amber-300/40" />
                    </div>
                </div>
                <div class="flex justify-end gap-3 pt-2">
                    <button type="button" class="rounded-full border border-zinc-700 px-4 py-2 text-sm text-zinc-300 hover:bg-zinc-800"
                            onclick="document.getElementById('modal-novo-veiculo').classList.add('hidden'); document.getElementById('modal-novo-veiculo').classList.remove('flex');">
                        Cancelar
                    </button>
                    <button type="submit" class="rounded-full bg-amber-300 px-4 py-2 text-sm font-semibold text-zinc-950 hover:bg-amber-200">
                        Salvar
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        document.querySelectorAll('[data-modal-target]').forEach(function(btn) {
            btn.addEventListener('click', function() {
                var modal = document.getElementById(btn.getAttribute('data-modal-target'));
                if (modal) { modal.classList.remove('hidden'); modal.classList.add('flex'); }
            });
        });
        document.querySelectorAll('[aria-label="Fechar"]').forEach(function(btn) {
            btn.addEventListener('click', function() {
                var modal = btn.closest('.fixed');
                if (modal) { modal.classList.add('hidden'); modal.classList.remove('flex'); }
            });
        });

        var horario  = ${horarioJson};
        var slotsMap = ${vagasJson};  // {"YYYY-MM-DD_HH": vagasDisponiveis}
        var diasMap  = ['domingo','segunda','terca','quarta','quinta','sexta','sabado'];
        var mesesPT = ['Janeiro','Fevereiro','Marco','Abril','Maio','Junho','Julho','Agosto','Setembro','Outubro','Novembro','Dezembro'];

        var calData = { form: null, date: new Date(), selected: null, duracao: 1, slotSelecionado: null };

        function selecionarVeiculo(sel) {
            var form = sel.closest('form');
            form.querySelector('[name="veiculoId"]').value        = sel.value;
            var opt = sel.options[sel.selectedIndex];
            form.querySelector('[name="veiculoDescricao"]').value = opt.dataset.desc || '';
        }

        function toggleHorario(checkbox, dia) {
            var on = checkbox.checked;
            document.getElementById('abertura_'   + dia).disabled = !on;
            document.getElementById('fechamento_' + dia).disabled = !on;
            document.getElementById('vagas_'      + dia).disabled = !on;
        }

        function formatDate(dt) {
            var y = dt.getFullYear();
            var m = String(dt.getMonth()+1).padStart(2,'0');
            var d = String(dt.getDate()).padStart(2,'0');
            return y + '-' + m + '-' + d;
        }

        function slotKey(dateStr, hora) {
            return dateStr + '_' + String(hora).padStart(2, '0');
        }

        // Verifica se uma hora inicial tem todos os slots consecutivos disponíveis
        function slotDisponivel(dateStr, horaInicio, duracao) {
            for (var h = horaInicio; h < horaInicio + duracao; h++) {
                var key = slotKey(dateStr, h);
                if (slotsMap.hasOwnProperty(key) && slotsMap[key] <= 0) return false;
            }
            return true;
        }

        function isDiaDisponivel(dt) {
            var dow  = dt.getDay();
            var info = horario[diasMap[dow]];
            if (!info || !info.aberto) return false;
            var dateStr = formatDate(dt);
            var abH = parseInt(info.abertura.split(':')[0]);
            var feH = parseInt(info.fechamento.split(':')[0]);
            var dur = calData.duracao || 1;
            // Dia disponível se existir pelo menos um horário de início válido
            for (var h = abH; h + dur <= feH; h++) {
                if (slotDisponivel(dateStr, h, dur)) return true;
            }
            return false;
        }

        function abrirCalendario(form, duracao) {
            calData.form = form;
            calData.reagId = null;
            calData.selected = null;
            calData.slotSelecionado = null;
            calData.duracao = duracao || 1;
            calData.date = new Date();
            document.getElementById('cal-titulo').textContent = 'Selecionar data e horario';
            renderCal();
            document.getElementById('cal-slots-section').classList.add('hidden');
            document.getElementById('cal-confirmar').disabled = true;
            var m = document.getElementById('modal-calendario');
            m.classList.remove('hidden');
            m.classList.add('flex');
        }

        var _cancelId = null;
        function confirmarCancelamento(id, servico, data, hora) {
            _cancelId = id;
            document.getElementById('cancel-ag-desc').textContent = servico + ' — ' + data + ' às ' + hora;
            var m = document.getElementById('modal-cancel-ag');
            m.classList.remove('hidden');
            m.classList.add('flex');
        }
        function fecharCancelamento() {
            document.getElementById('modal-cancel-ag').classList.add('hidden');
            document.getElementById('modal-cancel-ag').classList.remove('flex');
            _cancelId = null;
        }
        function executarCancelamento() {
            if (!_cancelId) return;
            document.getElementById('form-cancel-' + _cancelId).submit();
        }

        function abrirReagendar(agId, duracao) {
            calData.form = null;
            calData.reagId = agId;
            calData.selected = null;
            calData.slotSelecionado = null;
            calData.duracao = parseInt(duracao) || 1;
            calData.date = new Date();
            document.getElementById('cal-titulo').textContent = 'Reagendar — escolha novo horario';
            renderCal();
            document.getElementById('cal-slots-section').classList.add('hidden');
            document.getElementById('cal-confirmar').disabled = true;
            var m = document.getElementById('modal-calendario');
            m.classList.remove('hidden');
            m.classList.add('flex');
        }

        var _delId = null;
        function confirmarDeletar(id, nome) {
            _delId = id;
            document.getElementById('del-cli-label').textContent = nome;
            var m = document.getElementById('modal-del-cliente');
            m.classList.remove('hidden');
            m.classList.add('flex');
        }
        function fecharDeletar() {
            document.getElementById('modal-del-cliente').classList.add('hidden');
            document.getElementById('modal-del-cliente').classList.remove('flex');
            _delId = null;
        }
        function executarDeletar() {
            if (!_delId) return;
            document.getElementById('form-del-' + _delId).submit();
        }

        function abrirEditarCliente(id, nome) {
            document.getElementById('edit-cli-id').value = id;
            document.getElementById('edit-cli-label').textContent = nome;
            document.getElementById('edit-cli-nome').value = '';
            document.getElementById('edit-cli-telefone').value = '';
            document.getElementById('edit-cli-email').value = '';
            var m = document.getElementById('modal-editar-cliente');
            m.classList.remove('hidden');
            m.classList.add('flex');
        }
        function fecharEditarCliente() {
            var m = document.getElementById('modal-editar-cliente');
            m.classList.add('hidden');
            m.classList.remove('flex');
        }

        function toggleTel(btn) {
            var td = btn.closest('td');
            var masked = td.querySelector('.tel-masked');
            var real   = td.querySelector('.tel-real');
            var icon   = btn.querySelector('i');
            var isHidden = real.classList.contains('hidden');
            masked.classList.toggle('hidden', isHidden);
            real.classList.toggle('hidden', !isHidden);
            icon.className = isHidden ? 'fa-regular fa-eye-slash text-xs' : 'fa-regular fa-eye text-xs';
            td.querySelector('p').textContent = isHidden ? 'Visivel' : 'Mascarado';
        }

        function fecharCalendario() {
            var m = document.getElementById('modal-calendario');
            m.classList.add('hidden');
            m.classList.remove('flex');
            document.getElementById('cal-slots-section').classList.add('hidden');
            document.getElementById('cal-confirmar').disabled = true;
        }

        function renderCal() {
            var y = calData.date.getFullYear();
            var m = calData.date.getMonth();
            document.getElementById('cal-mes').textContent = mesesPT[m] + ' ' + y;

            var grid = document.getElementById('cal-grid');
            grid.innerHTML = '';

            var today = new Date(); today.setHours(0,0,0,0);
            var primeiro = new Date(y, m, 1).getDay();
            var total    = new Date(y, m+1, 0).getDate();

            for (var i = 0; i < primeiro; i++) {
                grid.insertAdjacentHTML('beforeend','<div></div>');
            }

            for (var d = 1; d <= total; d++) {
                var dt   = new Date(y, m, d);
                var past = dt < today;
                var open = !past && isDiaDisponivel(dt);
                var sel  = calData.selected && dt.toDateString() === calData.selected.toDateString();

                var base = 'rounded-xl text-sm font-medium py-1.5 transition focus:outline-none ';
                var cls;
                if (past) {
                    cls = base + 'text-zinc-600 cursor-not-allowed';
                } else if (open) {
                    cls = base + 'bg-emerald-500/20 text-emerald-300 hover:bg-emerald-500/40 cursor-pointer' + (sel ? ' ring-2 ring-emerald-400' : '');
                } else {
                    cls = base + 'bg-rose-500/20 text-rose-400 cursor-not-allowed';
                }

                var btn = '<button type="button" class="' + cls + '"';
                if (open) btn += ' onclick="selecionarDia(new Date(' + y + ',' + m + ',' + d + '))"';
                else       btn += ' disabled';
                btn += '>' + d + '</button>';
                grid.insertAdjacentHTML('beforeend', btn);
            }
        }

        function selecionarDia(dt) {
            calData.selected = dt;
            calData.slotSelecionado = null;
            renderCal();

            var dow  = dt.getDay();
            var info = horario[diasMap[dow]];
            var dateStr = formatDate(dt);
            var abH = parseInt(info.abertura.split(':')[0]);
            var feH = parseInt(info.fechamento.split(':')[0]);
            var dur = calData.duracao || 1;

            var container = document.getElementById('cal-slots-container');
            container.innerHTML = '';

            for (var h = abH; h + dur <= feH; h++) {
                var disponivel = slotDisponivel(dateStr, h, dur);
                var horaFim = h + dur;
                var label = String(h).padStart(2,'0') + ':00 – ' + String(horaFim).padStart(2,'0') + ':00';
                var cls = disponivel
                    ? 'slot-btn px-3 py-1.5 rounded-xl text-xs font-semibold border cursor-pointer transition border-emerald-400/30 bg-emerald-500/15 text-emerald-300 hover:bg-emerald-500/30'
                    : 'px-3 py-1.5 rounded-xl text-xs font-semibold border border-zinc-700 bg-zinc-800/50 text-zinc-600 cursor-not-allowed';
                var horaStr = String(h).padStart(2,'0') + ':00';
                var btn = '<button type="button" class="' + cls + '"';
                if (disponivel) btn += ' data-hora="' + horaStr + '" onclick="selecionarSlot(this)"';
                else btn += ' disabled';
                btn += '>' + label + '</button>';
                container.insertAdjacentHTML('beforeend', btn);
            }

            document.getElementById('cal-slots-section').classList.remove('hidden');
            document.getElementById('cal-confirmar').disabled = true;
        }

        function selecionarSlot(btn) {
            document.querySelectorAll('.slot-btn').forEach(function(b) {
                b.classList.remove('ring-2', 'ring-emerald-400');
            });
            btn.classList.add('ring-2', 'ring-emerald-400');
            calData.slotSelecionado = btn.dataset.hora;
            document.getElementById('cal-confirmar').disabled = false;
        }

        function confirmarAgendamento() {
            if (!calData.selected || !calData.slotSelecionado) return;

            var pad = function(n){ return String(n).padStart(2,'0'); };
            var d = calData.selected;
            var iso = d.getFullYear() + '-' + pad(d.getMonth()+1) + '-' + pad(d.getDate()) + 'T' + calData.slotSelecionado;

            if (calData.reagId) {
                // Reagendamento: preenche form oculto e submete
                var formReag = document.getElementById('form-reag-' + calData.reagId);
                formReag.querySelector('[name="dataHora"]').value = iso;
                fecharCalendario();
                formReag.submit();
            } else {
                // Novo agendamento: preenche form do servico
                calData.form.querySelector('[name="dataHora"]').value = iso;
                var label = pad(d.getDate()) + '/' + pad(d.getMonth()+1) + '/' + d.getFullYear() + ' as ' + calData.slotSelecionado;
                calData.form.querySelector('.data-display').textContent = label;
                fecharCalendario();
            }
        }
    </script>

    <!-- Modal Calendario -->
    <div id="modal-calendario" class="fixed inset-0 z-50 hidden items-center justify-center bg-black/60 px-4 py-10">
        <div class="w-full max-w-sm rounded-2xl border border-zinc-800 bg-zinc-900 p-6 shadow-2xl">
            <p id="cal-titulo" class="mb-3 text-sm font-semibold text-zinc-300">Selecionar data e horario</p>
            <div class="flex items-center justify-between mb-4">
                <button type="button" onclick="calData.date.setMonth(calData.date.getMonth()-1); renderCal();"
                        class="h-8 w-8 rounded-xl border border-zinc-700 bg-zinc-800 text-zinc-300 hover:bg-zinc-700 flex items-center justify-center">&#8249;</button>
                <span id="cal-mes" class="text-sm font-semibold text-white"></span>
                <button type="button" onclick="calData.date.setMonth(calData.date.getMonth()+1); renderCal();"
                        class="h-8 w-8 rounded-xl border border-zinc-700 bg-zinc-800 text-zinc-300 hover:bg-zinc-700 flex items-center justify-center">&#8250;</button>
            </div>
            <div class="grid grid-cols-7 text-center text-[11px] font-semibold uppercase tracking-wider text-zinc-500 mb-1">
                <span>Dom</span><span>Seg</span><span>Ter</span><span>Qua</span><span>Qui</span><span>Sex</span><span>Sab</span>
            </div>
            <div id="cal-grid" class="grid grid-cols-7 gap-1 text-center"></div>

            <div class="mt-3 flex items-center gap-3 text-xs text-zinc-500">
                <span class="flex items-center gap-1"><span class="inline-block h-3 w-3 rounded bg-emerald-500/30"></span>Disponivel</span>
                <span class="flex items-center gap-1"><span class="inline-block h-3 w-3 rounded bg-rose-500/30"></span>Indisponivel</span>
            </div>

            <div id="cal-slots-section" class="hidden mt-4 space-y-2">
                <label class="text-xs text-zinc-400">Selecione o horario de inicio:</label>
                <div id="cal-slots-container" class="flex flex-wrap gap-2 max-h-40 overflow-y-auto pr-1 [scrollbar-width:thin]"></div>
            </div>

            <div class="flex justify-end gap-2 mt-4">
                <button type="button" onclick="fecharCalendario()"
                        class="rounded-full border border-zinc-700 px-4 py-2 text-sm text-zinc-300 hover:bg-zinc-800">Cancelar</button>
                <button type="button" id="cal-confirmar" disabled onclick="confirmarAgendamento()"
                        class="rounded-full bg-indigo-400 px-4 py-2 text-sm font-semibold text-zinc-950 hover:bg-indigo-300 disabled:opacity-40 disabled:cursor-not-allowed">Confirmar</button>
            </div>
        </div>
    </div>
</body>
</html>
