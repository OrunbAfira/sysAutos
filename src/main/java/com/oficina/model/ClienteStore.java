package com.oficina.model;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.model.Filters;
import org.bson.Document;
import org.bson.types.ObjectId;

import com.oficina.db.MongoProvider;

import java.util.ArrayList;
import java.util.List;

public final class ClienteStore {
    private ClienteStore() {}

    private static MongoCollection<Document> collection() {
        return MongoProvider.database().getCollection("clientes");
    }

    public static List<Cliente> listar() {
        List<Cliente> lista = new ArrayList<>();
        for (Document doc : collection().find()) {
            lista.add(fromDocument(doc));
        }
        return lista;
    }

    public static void adicionar(Cliente cliente) {
        Document doc = new Document("nome", cliente.getNome())
                .append("cpf", cliente.getCpf())
                .append("telefone", cliente.getTelefone())
                .append("email", cliente.getEmail());
        collection().insertOne(doc);
    }

    public static void remover(String id) {
        collection().deleteOne(Filters.eq("_id", new ObjectId(id)));
    }

    private static Cliente fromDocument(Document doc) {
        return new Cliente(
                doc.getObjectId("_id").toHexString(),
                doc.getString("nome"),
                doc.getString("cpf"),
                doc.getString("telefone"),
                doc.getString("email")
        );
    }
}
