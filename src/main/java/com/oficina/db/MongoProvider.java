package com.oficina.db;

import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import com.mongodb.client.MongoDatabase;

/**
 * Provedor singleton de conexão com o MongoDB.
 * A conexão é inicializada na primeira chamada via double-checked locking
 * e reutilizada em todas as chamadas seguintes.
 * Requer as variáveis de ambiente (ou propriedades JVM) MONGODB_URI e MONGODB_DB.
 */
public final class MongoProvider {
    private static volatile MongoClient client;
    // Armazenamos o nome do banco para não precisar ler do sistema toda vez
    private static String databaseName;

    private MongoProvider() {
    }

    /**
     * Retorna a instância de {@link MongoDatabase} configurada.
     * Na primeira chamada, lê MONGODB_URI e MONGODB_DB do ambiente e cria o cliente.
     * Chamadas subsequentes retornam o banco diretamente, sem acesso ao ambiente.
     *
     * @return banco MongoDB pronto para uso
     * @throws IllegalStateException se MONGODB_URI não estiver configurada
     */
    public static MongoDatabase database() {
        MongoClient mongoClient = client;
        
        if (mongoClient == null) {
            synchronized (MongoProvider.class) {
                mongoClient = client;
                if (mongoClient == null) {
                    // A validação da URI e do Banco só acontece UMA vez na vida da aplicação
                    String uri = envOrProperty("MONGODB_URI");
                    if (uri == null || uri.isBlank()) {
                        throw new IllegalStateException("MONGODB_URI nao configurada. Defina a variavel de ambiente MONGODB_URI ou -DMONGODB_URI=... na JVM.");
                    }
                    
                    String dbName = envOrProperty("MONGODB_DB");
                    if (dbName == null || dbName.isBlank()) {
                        dbName = "oficina";
                    }
                    
                    mongoClient = MongoClients.create(uri);
                    client = mongoClient;
                    databaseName = dbName;
                }
            }
        }

        // Próximas chamadas vêm direto para cá, sem ler variáveis de ambiente do SO
        return mongoClient.getDatabase(databaseName);
    }

    private static String envOrProperty(String key) {
        String value = System.getenv(key);
        if (value != null && !value.isBlank()) {
            return value;
        }
        return System.getProperty(key);
    }
}