package com.oficina.model;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.model.Filters;
import com.mongodb.client.model.Sorts;
import com.mongodb.client.model.Updates;
import org.bson.Document;
import org.bson.types.ObjectId;
import com.oficina.db.MongoProvider;

import java.util.ArrayList;
import java.util.List;

/**
 * Camada de acesso a dados para a coleção "agendamentos" no MongoDB.
 * Resultados são ordenados por data e hora crescentes.
 */
public final class AgendamentoStore {
    private AgendamentoStore() {}

    private static MongoCollection<Document> collection() {
        return MongoProvider.database().getCollection("agendamentos");
    }

    /** Persiste um novo agendamento. */
    public static void registrar(Agendamento a) {
        collection().insertOne(new Document()
            .append("emailCliente",     a.getEmailCliente())
            .append("servicoId",        a.getServicoId())
            .append("servicoNome",      a.getServicoNome())
            .append("data",             a.getData())
            .append("hora",             a.getHora())
            .append("duracaoHoras",     a.getDuracaoHoras())
            .append("veiculoId",        a.getVeiculoId())
            .append("veiculoDescricao", a.getVeiculoDescricao())
            .append("status",           a.getStatus()));
    }

    /** Retorna os agendamentos não-cancelados do cliente, em ordem cronológica. */
    public static List<Agendamento> listarPorEmail(String email) {
        List<Agendamento> lista = new ArrayList<>();
        for (Document doc : collection()
                .find(Filters.and(
                    Filters.eq("emailCliente", email),
                    Filters.ne("status", "CANCELADO")
                ))
                .sort(Sorts.ascending("data", "hora"))) {
            lista.add(fromDoc(doc));
        }
        return lista;
    }

    /** Retorna todos os agendamentos (todos os status), em ordem cronológica. */
    public static List<Agendamento> listarTodos() {
        List<Agendamento> lista = new ArrayList<>();
        for (Document doc : collection().find().sort(Sorts.ascending("data", "hora"))) {
            lista.add(fromDoc(doc));
        }
        return lista;
    }

    /** Busca um agendamento pelo id. Retorna null se não encontrado. */
    public static Agendamento buscarPorId(String id) {
        Document doc = collection().find(Filters.eq("_id", new ObjectId(id))).first();
        return doc != null ? fromDoc(doc) : null;
    }

    /** Marca o agendamento como "CANCELADO". As vagas devem ser liberadas antes via {@link VagaStore}. */
    public static void cancelar(String id) {
        collection().updateOne(
            Filters.eq("_id", new ObjectId(id)),
            Updates.set("status", "CANCELADO")
        );
    }

    /** Atualiza data/hora e restaura o status para "CONFIRMADO". A troca de vagas deve ser feita antes via {@link VagaStore}. */
    public static void reagendar(String id, String novaData, String novaHora) {
        collection().updateOne(
            Filters.eq("_id", new ObjectId(id)),
            Updates.combine(
                Updates.set("data",   novaData),
                Updates.set("hora",   novaHora),
                Updates.set("status", "CONFIRMADO")
            )
        );
    }

    private static Agendamento fromDoc(Document doc) {
        Agendamento a = new Agendamento();
        a.setId(doc.getObjectId("_id").toHexString());
        a.setEmailCliente(doc.getString("emailCliente"));
        a.setServicoId(doc.getString("servicoId"));
        a.setServicoNome(doc.getString("servicoNome"));
        a.setData(doc.getString("data"));
        a.setHora(doc.getString("hora"));
        a.setStatus(doc.getString("status"));
        a.setVeiculoId(doc.getString("veiculoId"));
        a.setVeiculoDescricao(doc.getString("veiculoDescricao"));
        a.setDuracaoHoras(doc.getInteger("duracaoHoras", 1));
        return a;
    }
}
