package com.oficina.model;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.model.Filters;
import org.bson.Document;
import org.bson.types.ObjectId;

import com.oficina.db.MongoProvider;

import java.util.ArrayList;
import java.util.List;

/**
 * Camada de acesso a dados para a coleção "servicos" no MongoDB.
 */
public final class ServicoStore {
    private ServicoStore() {}

    private static MongoCollection<Document> collection() {
        return MongoProvider.database().getCollection("servicos");
    }

    /** Retorna todos os serviços cadastrados. */
    public static List<Servico> listar() {
        List<Servico> lista = new ArrayList<>();
        for (Document doc : collection().find()) {
            lista.add(fromDocument(doc));
        }
        return lista;
    }

    /** Persiste um novo serviço. O campo {@code id} é ignorado; o MongoDB gera o _id. */
    public static void adicionar(Servico servico) {
        Document doc = new Document("nome", servico.getNome())
                .append("descricao", servico.getDescricao())
                .append("preco", servico.getPreco())
                .append("duracaoHoras", servico.getDuracaoHoras());
        collection().insertOne(doc);
    }

    /** Remove o serviço pelo id (hex string do ObjectId). */
    public static void remover(String id) {
        collection().deleteOne(Filters.eq("_id", new ObjectId(id)));
    }

    private static Servico fromDocument(Document doc) {
        Number precoNum = (Number) doc.get("preco");
        double preco = precoNum != null ? precoNum.doubleValue() : 0.0;
        return new Servico(
                doc.getObjectId("_id").toHexString(),
                doc.getString("nome"),
                doc.getString("descricao"),
                preco,
                doc.getInteger("duracaoHoras", 1)
        );
    }
}
