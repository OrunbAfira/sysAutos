package com.oficina.model;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.model.Filters;
import com.mongodb.client.model.FindOneAndUpdateOptions;
import com.mongodb.client.model.ReturnDocument;
import com.mongodb.client.model.Updates;
import com.mongodb.client.model.UpdateOptions;
import org.bson.Document;
import com.oficina.db.MongoProvider;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.time.LocalDate;

/**
 * Gerencia a disponibilidade de vagas por slot de hora na coleção "vagas".
 * Cada slot tem chave "YYYY-MM-DD_HH" e armazena vagasTotal e vagasDisponiveis.
 * A reserva é atômica via findAndModify; o rollback é feito manualmente em caso de falha.
 */
public final class VagaStore {
    private VagaStore() {}

    /** Chave de slot: "YYYY-MM-DD_HH" */
    public static String slotKey(String data, int hora) {
        return data + "_" + String.format("%02d", hora);
    }

    private static MongoCollection<Document> collection() {
        return MongoProvider.database().getCollection("vagas");
    }

    /**
     * Garante que o documento para o slot exista com vagasTotal/vagasDisponiveis.
     * Usa $setOnInsert para não sobrescrever um documento já existente.
     */
    private static void garantirSlot(String key, int vagasTotal) {
        collection().updateOne(
            Filters.eq("_id", key),
            Updates.combine(
                Updates.setOnInsert("vagasTotal",       vagasTotal),
                Updates.setOnInsert("vagasDisponiveis", vagasTotal)
            ),
            new UpdateOptions().upsert(true)
        );
    }

    /**
     * Tenta reservar todos os slots consecutivos [horaInicio, horaInicio+duracao).
     * Retorna true em caso de sucesso, false se qualquer slot estiver esgotado (com rollback).
     */
    public static boolean tentarReservar(String data, int horaInicio, int duracao, int vagasPorSlot) {
        List<String> reservados = new ArrayList<>();

        for (int h = horaInicio; h < horaInicio + duracao; h++) {
            String key = slotKey(data, h);
            garantirSlot(key, vagasPorSlot);

            Document result = collection().findOneAndUpdate(
                Filters.and(Filters.eq("_id", key), Filters.gt("vagasDisponiveis", 0)),
                Updates.inc("vagasDisponiveis", -1),
                new FindOneAndUpdateOptions().returnDocument(ReturnDocument.AFTER)
            );

            if (result == null) {
                // Rollback dos slots já decrementados
                for (String r : reservados) {
                    collection().updateOne(Filters.eq("_id", r), Updates.inc("vagasDisponiveis", 1));
                }
                return false;
            }
            reservados.add(key);
        }
        return true;
    }

    /**
     * Retorna mapa de slotKey -> vagasDisponiveis para todos os slots já registrados.
     * Datas/horas sem entrada no banco possuem vagas cheias (não estão neste mapa).
     */
    public static Map<String, Integer> listarDisponiveis() {
        Map<String, Integer> mapa = new HashMap<>();
        for (Document doc : collection().find()) {
            String id = doc.getString("_id");
            if (id != null && id.contains("_")) { // exclui chaves antigas no formato "YYYY-MM-DD"
                mapa.put(id, doc.getInteger("vagasDisponiveis", 0));
            }
        }
        return mapa;
    }

    /** Devolve as vagas dos slots ao cancelar um agendamento. */
    public static void liberarSlots(String data, int horaInicio, int duracao) {
        for (int h = horaInicio; h < horaInicio + duracao; h++) {
            collection().updateOne(
                Filters.eq("_id", slotKey(data, h)),
                Updates.inc("vagasDisponiveis", 1)
            );
        }
    }

    public static final String[] DIA_MAP =
        {"domingo","segunda","terca","quarta","quinta","sexta","sabado"};

    /**
     * Calcula vagasDisponiveis por slot contando agendamentos reais.
     * Retorna mapa slotKey -> vagasDisponiveis para todos os slots com pelo menos 1 reserva.
     */
    public static Map<String, Integer> calcularDisponiveis(
            List<Agendamento> agendamentos,
            Map<String, HorarioDia> horario) {

        // Conta quantos agendamentos ocupam cada slot
        Map<String, Integer> ocupacao = new HashMap<>();
        for (Agendamento ag : agendamentos) {
            if (ag.getData() == null || ag.getHora() == null) continue;
            if ("CANCELADO".equals(ag.getStatus())) continue;
            int horaInicio = Integer.parseInt(ag.getHora().split(":")[0]);
            int duracao    = ag.getDuracaoHoras();
            for (int h = horaInicio; h < horaInicio + duracao; h++) {
                String key = slotKey(ag.getData(), h);
                ocupacao.merge(key, 1, Integer::sum);
            }
        }

        // Converte ocupação em vagasDisponiveis
        Map<String, Integer> disponivel = new HashMap<>();
        for (Map.Entry<String, Integer> e : ocupacao.entrySet()) {
            String key  = e.getKey(); // "YYYY-MM-DD_HH"
            String data = key.substring(0, 10);
            LocalDate ld  = LocalDate.parse(data);
            int dowJava = ld.getDayOfWeek().getValue(); // 1=seg...7=dom
            int dowJS   = dowJava == 7 ? 0 : dowJava;
            HorarioDia dia = horario.get(DIA_MAP[dowJS]);
            int vagasTotal = (dia != null) ? dia.getVagas() : 5;
            disponivel.put(key, Math.max(0, vagasTotal - e.getValue()));
        }
        return disponivel;
    }

    /** Serializa o mapa de disponibilidade em JSON para uso no front-end. */
    public static String toJson(Map<String, Integer> mapa) {
        StringBuilder sb = new StringBuilder("{");
        boolean first = true;
        for (Map.Entry<String, Integer> e : mapa.entrySet()) {
            if (!first) sb.append(",");
            sb.append("\"").append(e.getKey()).append("\":").append(e.getValue());
            first = false;
        }
        sb.append("}");
        return sb.toString();
    }
}
