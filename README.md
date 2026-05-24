# SysAuto — Sistema de Gestao de Oficina Mecanica

Aplicacao web desenvolvida em Java com arquitetura MVC usando Servlets e JSP. Permite que clientes agendem servicos de forma interativa e que gestores administrem toda a operacao da oficina por um painel centralizado.

## Tecnologias

- **Backend:** Java 17, Jakarta Servlets 6.0, JSP / JSTL
- **Banco de dados:** MongoDB Atlas com BCrypt para senhas
- **Frontend:** Tailwind CSS, Font Awesome
- **Servidor:** Jetty 12 via Maven plugin

## Funcionalidades

**Cliente**
- Cadastro e login com validacao de senha forte
- Agendamento de servicos com calendario de disponibilidade em tempo real
- Reagendamento e cancelamento de agendamentos
- Cadastro e gerenciamento de veiculos

**Gestor**
- Visao da agenda diaria e semanal
- Catalogo de servicos (criar e remover)
- Gestao de clientes em conformidade com a LGPD
- Configuracao de horarios e vagas por dia da semana

## Como executar

**Pre-requisitos:** Java 17+ e Maven 3.8+

```bash
git clone https://github.com/OrunbAfira/sysAuto.git
cd sysAuto
mvn jetty:run
```

Acesse: `http://localhost:8080/oficina-login/login`

Para gerar o WAR e fazer deploy em Tomcat 10+:

```bash
mvn clean package
```
