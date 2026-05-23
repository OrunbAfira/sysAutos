package com.oficina.model;

import com.mongodb.client.model.Filters;
import com.mongodb.client.model.Sorts;
import org.bson.Document;
import com.oficina.db.MongoProvider;

public final class LogStore {
    private LogStore() {}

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
        } catch (Exception e) {
            System.out.println("[LogStore] ERRO ao registrar log: " + e.getMessage());
        }
    }
}