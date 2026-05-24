package com.oficina.model;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.model.Filters;
import org.bson.Document;
import org.bson.types.ObjectId;

import com.oficina.db.MongoProvider;

import java.util.ArrayList;
import java.util.List;

/**
 * Camada de acesso a dados para a coleção "clientes" no MongoDB.
 * Clientes registrados aqui são entidades diretas (sem autenticação),
 * diferentemente de {@link UsuarioStore} que gerencia usuários com login.
 */
public final class ClienteStore {
    private ClienteStore() {}

    private static MongoCollection<Document> collection() {
        return MongoProvider.database().getCollection("clientes");
    }

    /** Retorna todos os clientes cadastrados. */
    public static List<Cliente> listar() {
        List<Cliente> lista = new ArrayList<>();
        for (Document doc : collection().find()) {
            lista.add(fromDocument(doc));
        }
        return lista;
    }

    /** Persiste um novo cliente. O campo {@code id} do objeto é ignorado; o MongoDB gera o _id. */
    public static void adicionar(Cliente cliente) {
        Document doc = new Document("nome", cliente.getNome())
                .append("cpf", cliente.getCpf())
                .append("telefone", cliente.getTelefone())
                .append("email", cliente.getEmail());
        collection().insertOne(doc);
    }

    /** Remove o cliente pelo seu id (hex string do ObjectId). */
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
