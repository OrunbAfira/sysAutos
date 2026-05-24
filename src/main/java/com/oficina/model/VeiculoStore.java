package com.oficina.model;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.model.Filters;
import org.bson.Document;
import org.bson.types.ObjectId;
import com.oficina.db.MongoProvider;

import java.util.ArrayList;
import java.util.List;

/**
 * Camada de acesso a dados para a coleção "veiculos" no MongoDB.
 */
public final class VeiculoStore {
    private VeiculoStore() {}

    private static MongoCollection<Document> collection() {
        return MongoProvider.database().getCollection("veiculos");
    }

    /** Persiste um novo veículo. */
    public static void adicionar(Veiculo v) {
        collection().insertOne(new Document()
            .append("emailCliente", v.getEmailCliente())
            .append("marca",  v.getMarca())
            .append("modelo", v.getModelo())
            .append("ano",    v.getAno())
            .append("placa",  v.getPlaca())
            .append("cor",    v.getCor()));
    }

    /** Remove o veículo pelo id (hex string do ObjectId). Silencia erros de id inválido. */
    public static void remover(String id) {
        try { collection().deleteOne(Filters.eq("_id", new ObjectId(id))); }
        catch (Exception ignored) {}
    }

    /** Retorna todos os veículos cadastrados (usado pela visão do gestor). */
    public static List<Veiculo> listarTodos() {
        List<Veiculo> lista = new ArrayList<>();
        for (Document doc : collection().find()) {
            lista.add(fromDoc(doc));
        }
        return lista;
    }

    /** Retorna os veículos do cliente identificado pelo e-mail. */
    public static List<Veiculo> listarPorEmail(String email) {
        List<Veiculo> lista = new ArrayList<>();
        for (Document doc : collection().find(Filters.eq("emailCliente", email))) {
            lista.add(fromDoc(doc));
        }
        return lista;
    }

    private static Veiculo fromDoc(Document doc) {
        Veiculo v = new Veiculo();
        v.setId(doc.getObjectId("_id").toHexString());
        v.setEmailCliente(doc.getString("emailCliente"));
        v.setMarca(doc.getString("marca"));
        v.setModelo(doc.getString("modelo"));
        v.setAno(doc.getString("ano"));
        v.setPlaca(doc.getString("placa") != null ? doc.getString("placa") : "");
        v.setCor(doc.getString("cor"));
        return v;
    }
}
