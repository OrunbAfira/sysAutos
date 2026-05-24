package com.oficina.model;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.model.Filters;
import com.mongodb.client.model.ReplaceOptions;
import org.bson.Document;

import com.oficina.db.MongoProvider;

import java.util.LinkedHashMap;
import java.util.Map;

/**
 * Camada de acesso a dados para o horário de funcionamento da oficina.
 * Persiste um único documento com id "horario_funcionamento" na coleção "horario".
 * Quando não há configuração salva, retorna os padrões: seg-sex 08:00–18:00, sáb-dom fechados.
 */
public final class HorarioStore {

    public static final String[] DIAS = {
        "segunda", "terca", "quarta", "quinta", "sexta", "sabado", "domingo"
    };

    public static final String[] DIAS_LABEL = {
        "Segunda-feira", "Terca-feira", "Quarta-feira", "Quinta-feira",
        "Sexta-feira", "Sabado", "Domingo"
    };

    private HorarioStore() {}

    private static MongoCollection<Document> collection() {
        return MongoProvider.database().getCollection("horario");
    }

    /**
     * Carrega o horário do banco. Dias não configurados recebem o padrão
     * (aberto seg-sex, fechado sáb-dom, 08:00–18:00, 5 vagas).
     */
    public static Map<String, HorarioDia> carregar() {
        Document doc = collection().find(Filters.eq("_id", "horario_funcionamento")).first();
        Map<String, HorarioDia> mapa = new LinkedHashMap<>();
        for (int i = 0; i < DIAS.length; i++) {
            String dia = DIAS[i];
            boolean defaultAberto = i < 5; // seg-sex abertos por padrao
            if (doc != null && doc.containsKey(dia)) {
                Document d = doc.get(dia, Document.class);
                mapa.put(dia, new HorarioDia(
                    Boolean.TRUE.equals(d.getBoolean("aberto")),
                    d.getString("abertura"),
                    d.getString("fechamento"),
                    d.getInteger("vagas", 5)
                ));
            } else {
                mapa.put(dia, new HorarioDia(defaultAberto, "08:00", "18:00", 5));
            }
        }
        return mapa;
    }

    /** Persiste o horário completo (upsert). Substitui o documento anterior integralmente. */
    public static void salvar(Map<String, HorarioDia> horario) {
        Document doc = new Document("_id", "horario_funcionamento");
        for (Map.Entry<String, HorarioDia> e : horario.entrySet()) {
            HorarioDia d = e.getValue();
            doc.append(e.getKey(), new Document("aberto", d.isAberto())
                .append("abertura", d.getAbertura())
                .append("fechamento", d.getFechamento())
                .append("vagas", d.getVagas()));
        }
        collection().replaceOne(
            Filters.eq("_id", "horario_funcionamento"),
            doc,
            new ReplaceOptions().upsert(true)
        );
    }

    /** Retorna o horario como JSON para uso no JavaScript do front-end */
    public static String toJson(Map<String, HorarioDia> horario) {
        StringBuilder sb = new StringBuilder("{");
        boolean first = true;
        for (Map.Entry<String, HorarioDia> e : horario.entrySet()) {
            if (!first) sb.append(",");
            HorarioDia d = e.getValue();
            sb.append("\"").append(e.getKey()).append("\":{")
              .append("\"aberto\":").append(d.isAberto()).append(",")
              .append("\"abertura\":\"").append(d.getAbertura()).append("\",")
              .append("\"fechamento\":\"").append(d.getFechamento()).append("\",")
              .append("\"vagas\":").append(d.getVagas())
              .append("}");
            first = false;
        }
        sb.append("}");
        return sb.toString();
    }
}
