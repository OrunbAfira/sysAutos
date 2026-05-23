<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Política de Privacidade - Oficina Mecânica</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" referrerpolicy="no-referrer" />
    <style>
        html { scroll-behavior: smooth; }
        .section-card { @apply rounded-2xl border border-white/8 bg-white/4 p-6 mb-6; }
    </style>
</head>
<body class="min-h-screen bg-slate-950 text-slate-100">
    <div class="relative isolate overflow-hidden">
        <div class="absolute inset-0 -z-10 bg-[radial-gradient(1000px_circle_at_15%_10%,rgba(14,116,144,0.25),transparent_60%)]"></div>

        <!-- Cabeçalho -->
        <header class="border-b border-white/8 bg-slate-950/80 backdrop-blur sticky top-0 z-10">
            <div class="mx-auto max-w-4xl px-6 py-4 flex items-center justify-between">
                <div class="flex items-center gap-3">
                    <div class="flex h-8 w-8 items-center justify-center rounded-xl bg-emerald-400/20">
                        <i class="fa-solid fa-shield-halved text-emerald-300 text-sm"></i>
                    </div>
                    <span class="text-sm font-semibold text-white">Oficina Mecânica</span>
                </div>
                <a href="${pageContext.request.contextPath}/register"
                   class="inline-flex items-center gap-2 rounded-full border border-white/10 bg-white/5 px-4 py-1.5 text-xs text-slate-300 hover:bg-white/10 transition">
                    <i class="fa-solid fa-arrow-left text-[10px]"></i> Voltar ao cadastro
                </a>
            </div>
        </header>

        <div class="mx-auto max-w-4xl px-6 py-12">

            <!-- Título -->
            <div class="mb-10">
                <div class="inline-flex items-center gap-2 rounded-full border border-emerald-400/30 bg-emerald-400/10 px-3 py-1 text-xs text-emerald-300 mb-4">
                    <i class="fa-solid fa-file-shield"></i>
                    Lei 13.709/2018 — LGPD
                </div>
                <h1 class="text-3xl font-bold text-white sm:text-4xl">Política de Privacidade</h1>
                <p class="mt-3 text-slate-400">Versão 1.0 &mdash; Última atualização: maio de 2025</p>
                <p class="mt-4 text-slate-300 leading-relaxed">
                    Esta Política descreve como a <strong class="text-white">Oficina Mecânica</strong> coleta, utiliza,
                    armazena e protege seus dados pessoais, em conformidade com a
                    Lei Geral de Proteção de Dados (Lei n.º 13.709/2018).
                </p>
            </div>

            <!-- Índice -->
            <nav class="mb-10 rounded-2xl border border-white/8 bg-white/4 p-6">
                <p class="text-xs font-semibold uppercase tracking-widest text-slate-400 mb-4">Índice</p>
                <ol class="space-y-2 text-sm text-slate-300">
                    <li><a href="#controlador" class="hover:text-emerald-300 transition"><span class="text-slate-500 mr-2">1.</span>Controlador de Dados</a></li>
                    <li><a href="#dados" class="hover:text-emerald-300 transition"><span class="text-slate-500 mr-2">2.</span>Dados Coletados e Finalidade</a></li>
                    <li><a href="#base-legal" class="hover:text-emerald-300 transition"><span class="text-slate-500 mr-2">3.</span>Base Legal</a></li>
                    <li><a href="#retencao" class="hover:text-emerald-300 transition"><span class="text-slate-500 mr-2">4.</span>Retenção e Exclusão</a></li>
                    <li><a href="#compartilhamento" class="hover:text-emerald-300 transition"><span class="text-slate-500 mr-2">5.</span>Compartilhamento</a></li>
                    <li><a href="#seguranca" class="hover:text-emerald-300 transition"><span class="text-slate-500 mr-2">6.</span>Segurança</a></li>
                    <li><a href="#contato" class="hover:text-emerald-300 transition"><span class="text-slate-500 mr-2">7.</span>Contato e Encarregado (DPO)</a></li>
                    <li><a href="#alteracoes" class="hover:text-emerald-300 transition"><span class="text-slate-500 mr-2">8.</span>Alterações desta Política</a></li>
                </ol>
            </nav>

            <!-- 1. Controlador -->
            <section id="controlador" class="mb-8 rounded-2xl border border-white/8 bg-white/4 p-6">
                <h2 class="flex items-center gap-3 text-lg font-semibold text-white mb-4">
                    <span class="flex h-7 w-7 items-center justify-center rounded-lg bg-slate-800 text-xs font-bold text-slate-300">1</span>
                    Controlador de Dados
                </h2>
                <div class="space-y-2 text-sm text-slate-300 leading-relaxed">
                    <p>O <strong class="text-white">controlador</strong> responsável pelo tratamento dos seus dados é:</p>
                    <div class="mt-3 rounded-xl border border-white/8 bg-slate-900/60 p-4 space-y-1">
                        <p><span class="text-slate-400">Razão social:</span> <span class="text-white font-medium">Oficina Mecânica Ltda.</span></p>
                        <p><span class="text-slate-400">CNPJ:</span> 00.000.000/0001-00</p>
                        <p><span class="text-slate-400">Endereço:</span> Rua Exemplo, 123 — São Paulo/SP</p>
                        <p><span class="text-slate-400">E-mail:</span> <a href="mailto:privacidade@oficina.com" class="text-emerald-300 hover:underline">privacidade@oficina.com</a></p>
                    </div>
                </div>
            </section>

            <!-- 2. Dados coletados -->
            <section id="dados" class="mb-8 rounded-2xl border border-white/8 bg-white/4 p-6">
                <h2 class="flex items-center gap-3 text-lg font-semibold text-white mb-4">
                    <span class="flex h-7 w-7 items-center justify-center rounded-lg bg-slate-800 text-xs font-bold text-slate-300">2</span>
                    Dados Coletados e Finalidade
                </h2>
                <p class="text-sm text-slate-300 mb-4">Coletamos apenas os dados estritamente necessários (princípio da minimização — art. 6º, III):</p>
                <div class="overflow-x-auto rounded-xl border border-white/8">
                    <table class="min-w-full text-sm">
                        <thead class="bg-slate-900/60 text-xs uppercase tracking-wider text-slate-400">
                            <tr>
                                <th class="px-4 py-3 text-left">Dado</th>
                                <th class="px-4 py-3 text-left">Por que coletamos</th>
                                <th class="px-4 py-3 text-left">Obrigatório</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-white/5 text-slate-300">
                            <tr class="hover:bg-white/3 transition">
                                <td class="px-4 py-3 font-medium text-white">Nome completo</td>
                                <td class="px-4 py-3">Identificação nos agendamentos</td>
                                <td class="px-4 py-3"><span class="text-rose-300">Sim</span></td>
                            </tr>
                            <tr class="hover:bg-white/3 transition">
                                <td class="px-4 py-3 font-medium text-white">E-mail</td>
                                <td class="px-4 py-3">Login, comunicados e confirmações</td>
                                <td class="px-4 py-3"><span class="text-rose-300">Sim</span></td>
                            </tr>
                            <tr class="hover:bg-white/3 transition">
                                <td class="px-4 py-3 font-medium text-white">Senha</td>
                                <td class="px-4 py-3">Autenticação (armazenada com hash BCrypt)</td>
                                <td class="px-4 py-3"><span class="text-rose-300">Sim</span></td>
                            </tr>
                            <tr class="hover:bg-white/3 transition">
                                <td class="px-4 py-3 font-medium text-white">CPF</td>
                                <td class="px-4 py-3">Emissão de recibos e notas fiscais</td>
                                <td class="px-4 py-3"><span class="text-slate-400">Opcional</span></td>
                            </tr>
                            <tr class="hover:bg-white/3 transition">
                                <td class="px-4 py-3 font-medium text-white">Telefone</td>
                                <td class="px-4 py-3">Contato para confirmação de serviços</td>
                                <td class="px-4 py-3"><span class="text-slate-400">Opcional</span></td>
                            </tr>
                            <tr class="hover:bg-white/3 transition">
                                <td class="px-4 py-3 font-medium text-white">Dados do veículo</td>
                                <td class="px-4 py-3">Execução e histórico do serviço</td>
                                <td class="px-4 py-3"><span class="text-slate-400">Opcional</span></td>
                            </tr>
                            <tr class="hover:bg-white/3 transition">
                                <td class="px-4 py-3 font-medium text-white">IP de consentimento</td>
                                <td class="px-4 py-3">Registro auditável do aceite da política</td>
                                <td class="px-4 py-3"><span class="text-rose-300">Automático</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </section>

            <!-- 3. Base legal -->
            <section id="base-legal" class="mb-8 rounded-2xl border border-white/8 bg-white/4 p-6">
                <h2 class="flex items-center gap-3 text-lg font-semibold text-white mb-4">
                    <span class="flex h-7 w-7 items-center justify-center rounded-lg bg-slate-800 text-xs font-bold text-slate-300">3</span>
                    Base Legal (art. 7º, LGPD)
                </h2>
                <div class="space-y-3 text-sm text-slate-300">
                    <div class="flex gap-3 rounded-xl border border-emerald-400/20 bg-emerald-400/5 p-4">
                        <i class="fa-solid fa-check-circle text-emerald-400 mt-0.5 shrink-0"></i>
                        <div>
                            <p class="font-medium text-white">Consentimento (art. 7º, I)</p>
                            <p class="text-slate-400">Você autoriza expressamente o tratamento ao aceitar esta política no cadastro. O consentimento pode ser revogado a qualquer momento.</p>
                        </div>
                    </div>
                    <div class="flex gap-3 rounded-xl border border-blue-400/20 bg-blue-400/5 p-4">
                        <i class="fa-solid fa-file-contract text-blue-400 mt-0.5 shrink-0"></i>
                        <div>
                            <p class="font-medium text-white">Execução de contrato (art. 7º, V)</p>
                            <p class="text-slate-400">Dados de agendamento são necessários para a prestação do serviço mecânico contratado.</p>
                        </div>
                    </div>
                    <div class="flex gap-3 rounded-xl border border-amber-400/20 bg-amber-400/5 p-4">
                        <i class="fa-solid fa-scale-balanced text-amber-400 mt-0.5 shrink-0"></i>
                        <div>
                            <p class="font-medium text-white">Legítimo interesse (art. 7º, IX)</p>
                            <p class="text-slate-400">Registros de acesso são mantidos para segurança do sistema e prevenção de fraudes.</p>
                        </div>
                    </div>
                </div>
            </section>

            <!-- 4. Retenção -->
            <section id="retencao" class="mb-8 rounded-2xl border border-white/8 bg-white/4 p-6">
                <h2 class="flex items-center gap-3 text-lg font-semibold text-white mb-4">
                    <span class="flex h-7 w-7 items-center justify-center rounded-lg bg-slate-800 text-xs font-bold text-slate-300">4</span>
                    Retenção e Exclusão de Dados
                </h2>
                <div class="space-y-3 text-sm text-slate-300 leading-relaxed">
                    <p>Mantemos seus dados pelo tempo necessário às finalidades informadas:</p>
                    <ul class="mt-2 space-y-2">
                        <li class="flex items-start gap-2"><i class="fa-solid fa-circle text-[6px] text-slate-500 mt-2"></i><span><strong class="text-white">Dados de cadastro:</strong> enquanto a conta estiver ativa. Ao excluir a conta, o documento é deletado do banco.</span></li>
                        <li class="flex items-start gap-2"><i class="fa-solid fa-circle text-[6px] text-slate-500 mt-2"></i><span><strong class="text-white">Logs de acesso a dados sensíveis:</strong> 6 meses, conforme Marco Civil da Internet (Lei 12.965/2014).</span></li>
                        <li class="flex items-start gap-2"><i class="fa-solid fa-circle text-[6px] text-slate-500 mt-2"></i><span><strong class="text-white">Registro de consentimento:</strong> preservado em coleção separada mesmo após exclusão da conta, para fins de auditoria legal.</span></li>
                    </ul>
                    <p class="mt-3 rounded-xl border border-white/8 bg-slate-900/60 p-3 text-slate-400">
                        <i class="fa-solid fa-info-circle text-slate-500 mr-2"></i>
                        Ao excluir a conta, seus dados pessoais são removidos imediatamente. O registro de consentimento é arquivado separadamente por obrigação legal e não permite identificação ativa do titular.
                    </p>
                </div>
            </section>

            <!-- 5. Compartilhamento -->
            <section id="compartilhamento" class="mb-8 rounded-2xl border border-white/8 bg-white/4 p-6">
                <h2 class="flex items-center gap-3 text-lg font-semibold text-white mb-4">
                    <span class="flex h-7 w-7 items-center justify-center rounded-lg bg-slate-800 text-xs font-bold text-slate-300">5</span>
                    Compartilhamento de Dados
                </h2>
                <div class="space-y-3 text-sm text-slate-300 leading-relaxed">
                    <p>Seus dados <strong class="text-white">não são vendidos</strong> a terceiros. Podemos compartilhá-los somente com:</p>
                    <ul class="mt-2 space-y-2">
                        <li class="flex items-start gap-2"><i class="fa-solid fa-circle text-[6px] text-slate-500 mt-2"></i><span><strong class="text-white">MongoDB Atlas (MongoDB, Inc.):</strong> banco de dados em nuvem com criptografia em repouso e em trânsito.</span></li>
                        <li class="flex items-start gap-2"><i class="fa-solid fa-circle text-[6px] text-slate-500 mt-2"></i><span><strong class="text-white">Autoridades públicas:</strong> quando exigido por lei, ordem judicial ou regulação.</span></li>
                    </ul>
                </div>
            </section>

            <!-- 6. Segurança -->
            <section id="seguranca" class="mb-8 rounded-2xl border border-white/8 bg-white/4 p-6">
                <h2 class="flex items-center gap-3 text-lg font-semibold text-white mb-4">
                    <span class="flex h-7 w-7 items-center justify-center rounded-lg bg-slate-800 text-xs font-bold text-slate-300">6</span>
                    Medidas de Segurança (art. 46, LGPD)
                </h2>
                <div class="grid gap-3 sm:grid-cols-2">
                    <div class="flex items-start gap-3 rounded-xl border border-white/8 bg-slate-900/60 p-4">
                        <i class="fa-solid fa-lock text-emerald-400 mt-0.5"></i>
                        <div>
                            <p class="text-sm font-medium text-white">Senhas com BCrypt</p>
                            <p class="text-xs text-slate-400 mt-1">Hash com fator de custo 12. Nunca armazenamos senhas em texto puro.</p>
                        </div>
                    </div>
                    <div class="flex items-start gap-3 rounded-xl border border-white/8 bg-slate-900/60 p-4">
                        <i class="fa-solid fa-shield-virus text-blue-400 mt-0.5"></i>
                        <div>
                            <p class="text-sm font-medium text-white">Proteção contra força bruta</p>
                            <p class="text-xs text-slate-400 mt-1">Bloqueio automático após 5 tentativas incorretas por 15 minutos.</p>
                        </div>
                    </div>
                    <div class="flex items-start gap-3 rounded-xl border border-white/8 bg-slate-900/60 p-4">
                        <i class="fa-solid fa-rotate text-amber-400 mt-0.5"></i>
                        <div>
                            <p class="text-sm font-medium text-white">Proteção de sessão</p>
                            <p class="text-xs text-slate-400 mt-1">Proteção contra session fixation e timeout automático em 30 minutos.</p>
                        </div>
                    </div>
                    <div class="flex items-start gap-3 rounded-xl border border-white/8 bg-slate-900/60 p-4">
                        <i class="fa-solid fa-eye-slash text-purple-400 mt-0.5"></i>
                        <div>
                            <p class="text-sm font-medium text-white">Mascaramento de dados</p>
                            <p class="text-xs text-slate-400 mt-1">CPF, telefone, e-mail e placa exibidos de forma mascarada para gestores.</p>
                        </div>
                    </div>
                </div>
            </section>


            <!-- 8. Contato DPO -->
            <section id="contato" class="mb-8 rounded-2xl border border-emerald-400/20 bg-emerald-400/5 p-6">
                <h2 class="flex items-center gap-3 text-lg font-semibold text-white mb-4">
                    <span class="flex h-7 w-7 items-center justify-center rounded-lg bg-emerald-400/20 text-xs font-bold text-emerald-300">7</span>
                    Contato e Encarregado (DPO)
                </h2>
                <p class="text-sm text-slate-300 mb-4">
                    Nosso Encarregado de Proteção de Dados (DPO), conforme exigido pelo art. 41 da LGPD:
                </p>
                <div class="rounded-xl border border-white/8 bg-slate-900/60 p-4 space-y-2 text-sm">
                    <p><span class="text-slate-400">Nome:</span> <span class="text-white font-medium">Responsável de Privacidade</span></p>
                    <p><span class="text-slate-400">E-mail:</span>
                        <a href="mailto:privacidade@oficina.com" class="text-emerald-300 hover:underline">privacidade@oficina.com</a>
                    </p>
                    <p><span class="text-slate-400">Telefone:</span> (11) 3222-0909</p>
                    <p><span class="text-slate-400">Horário de atendimento:</span> Seg a Sex, 08h–18h</p>
                </div>
                <p class="mt-4 text-xs text-slate-400">
                    Você também pode registrar reclamações perante a
                    <a href="https://www.gov.br/anpd" target="_blank" class="text-emerald-300 hover:underline">
                        Autoridade Nacional de Proteção de Dados (ANPD)
                    </a>.
                </p>
            </section>

            <!-- 9. Alterações -->
            <section id="alteracoes" class="mb-8 rounded-2xl border border-white/8 bg-white/4 p-6">
                <h2 class="flex items-center gap-3 text-lg font-semibold text-white mb-4">
                    <span class="flex h-7 w-7 items-center justify-center rounded-lg bg-slate-800 text-xs font-bold text-slate-300">8</span>
                    Alterações desta Política
                </h2>
                <p class="text-sm text-slate-300 leading-relaxed">
                    Podemos atualizar esta Política periodicamente. Quando isso ocorrer, atualizaremos a data no topo desta página e,
                    em caso de mudanças relevantes, notificaremos por e-mail. O uso continuado do sistema após a notificação
                    implica aceite da nova versão. Versões anteriores ficam disponíveis mediante solicitação ao DPO.
                </p>
            </section>

            <!-- Rodapé -->
            <footer class="mt-10 border-t border-white/8 pt-8 flex flex-col sm:flex-row items-center justify-between gap-4 text-xs text-slate-500">
                <p>&copy; 2025 Oficina Mecânica. Todos os direitos reservados.</p>
                <div class="flex items-center gap-2">
                    <i class="fa-solid fa-shield-halved text-emerald-500"></i>
                    <span>Em conformidade com a Lei 13.709/2018 (LGPD)</span>
                </div>
            </footer>

        </div>
    </div>
</body>
</html>