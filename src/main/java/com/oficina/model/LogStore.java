package com.oficina.model;

import com.mongodb.client.model.Filters;
import org.bson.Document;
import com.oficina.db.MongoProvider;

/**
 * Registro de auditoria de ações do gestor.
 * Cada entrada expira automaticamente após 6 meses (campo "expiraEm").
 */
public final class LogStore {
    private LogStore() {}

    /**
     * Persiste uma entrada de log.
     *
     * @param acao        código da ação (ex.: "ACESSO_LISTA_CLIENTES")
     * @param emailGestor e-mail do gestor que realizou a ação
     * @param detalhe     descrição livre para contexto adicional
     */
    public static void registrar(String acao, String emailGestor, String detalhe) {
        try {
            MongoProvider.database().getCollection("logs_acesso").insertOne(
                new Document("acao",        acao)
                    .append("gestor",       emailGestor)
                    .append("detalhe",      detalhe)
                    .append("timestamp",    java.time.Instant.now().toString())
                    .append("expiraEm",     java.time.Instant.now()
                                .plusSeconds(180L * 24 * 60 * 60).toString()) // 6 meses
            );
        } catch (Exception ignored) {}
    }
}