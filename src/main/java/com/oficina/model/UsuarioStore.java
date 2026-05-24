package com.oficina.model;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.model.Filters;
import com.mongodb.client.model.IndexOptions;
import com.mongodb.client.model.Indexes;
import com.mongodb.client.model.Updates;
import org.bson.Document;
import org.bson.types.ObjectId;
import org.mindrot.jbcrypt.BCrypt;

import com.oficina.db.MongoProvider;

import java.util.ArrayList;
import java.util.List;

/**
 * Camada de acesso a dados para a coleção "usuarios" no MongoDB.
 * Gerencia autenticação (BCrypt), cadastro com consentimento LGPD,
 * e exclusão com arquivamento do registro de consentimento.
 */
public final class UsuarioStore {
    private UsuarioStore() {
    }

    private static MongoCollection<Document> col() {
        return MongoProvider.database().getCollection("usuarios");
    }

    private static MongoCollection<Document> collection() {
        MongoCollection<Document> col = col();
        try { col.dropIndex("usuario_1"); } catch (Exception ignored) {}
        try { col.dropIndex("email_1"); } catch (Exception ignored) {}
        col.deleteMany(Filters.or(Filters.eq("email", null), Filters.exists("email", false)));
        col.createIndex(Indexes.ascending("email"), new IndexOptions().unique(true));
        return col;
    }

    /**
     * Valida credenciais do usuário.
     * Suporta senhas legadas em plain-text: na primeira validação bem-sucedida migra para BCrypt hash.
     *
     * @return true se as credenciais são válidas
     */
    public static boolean validar(String email, String senha) {
        if (isBlank(email) || isBlank(senha)) return false;
        Document doc = collection().find(Filters.eq("email", email)).first();
        if (doc == null) return false;
        String hash = doc.getString("senha");
        if (hash == null) return false;
        // suporte a senhas em plain-text legadas (migra para hash na primeira vez)
        if (hash.startsWith("$2")) {
            return BCrypt.checkpw(senha, hash);
        } else {
            if (senha.equals(hash)) {
                // migra para hash
                col().updateOne(Filters.eq("email", email),
                    Updates.set("senha", BCrypt.hashpw(senha, BCrypt.gensalt(12))));
                return true;
            }
            return false;
        }
    }

    /** Verifica se já existe um usuário cadastrado com o e-mail informado. */
    public static boolean existeEmail(String email) {
        if (isBlank(email)) {
            return false;
        }
        return collection().countDocuments(Filters.eq("email", email)) > 0;
    }

    /**
     * Cadastra um novo usuário com hash BCrypt da senha e registro de consentimento LGPD.
     *
     * @param dataConsentimento data/hora ISO-8601 da aceitação (usa Instant.now() se null)
     * @param ipConsentimento   IP do cliente no momento do cadastro
     * @return true se o cadastro foi realizado; false se e-mail já existir ou dados inválidos
     */
    public static boolean adicionar(Usuario usuario, String dataConsentimento, String ipConsentimento) {
        if (usuario == null || isBlank(usuario.getEmail()) || isBlank(usuario.getSenha())) {
            return false;
        }
        if (existeEmail(usuario.getEmail())) {
            return false;
        }
        String hash = BCrypt.hashpw(usuario.getSenha(), BCrypt.gensalt(12));
        Document doc = new Document("email", usuario.getEmail())
                .append("senha", hash)
                .append("nome", usuario.getNome())
                .append("cpf", usuario.getCpf())
                .append("telefone", usuario.getTelefone())
                .append("consentimento", new Document()
                    .append("aceito", true)
                    .append("data", dataConsentimento != null ? dataConsentimento : java.time.Instant.now().toString())
                    .append("ip", ipConsentimento != null ? ipConsentimento : "")
                    .append("versao", "1.0"));
        collection().insertOne(doc);
        return true;
    }

    /**
     * Remove o usuário e arquiva seu registro de consentimento em "consentimentos_arquivados"
     * para conformidade com LGPD art. 7.
     */
    public static void remover(String id) {
        if (isBlank(id)) return;
        try {
            ObjectId oid = new ObjectId(id);
            Document doc = col().find(Filters.eq("_id", oid)).first();
            if (doc != null) {
                // Preserva o registro de consentimento antes de deletar (LGPD art. 7)
                Document consentimento = doc.get("consentimento", Document.class);
                if (consentimento != null) {
                    MongoProvider.database().getCollection("consentimentos_arquivados").insertOne(
                        new Document("usuarioId", oid.toHexString())
                            .append("email", doc.getString("email"))
                            .append("consentimento", consentimento)
                            .append("deletadoEm", java.time.Instant.now().toString())
                    );
                }
                col().deleteOne(Filters.eq("_id", oid));
            }
        } catch (Exception ignored) {}
    }

    /** Atualiza os campos não-nulos/não-brancos do usuário. Campos omitidos não são alterados. */
    public static void atualizar(String id, String nome, String telefone, String email) {
        if (isBlank(id)) return;
        List<org.bson.conversions.Bson> campos = new ArrayList<>();
        if (!isBlank(nome))     campos.add(Updates.set("nome", nome.trim()));
        if (!isBlank(telefone)) campos.add(Updates.set("telefone", telefone.trim()));
        if (!isBlank(email))    campos.add(Updates.set("email", email.trim()));
        if (campos.isEmpty()) return;
        try {
            col().updateOne(
                Filters.eq("_id", new ObjectId(id)),
                Updates.combine(campos)
            );
        } catch (Exception ignored) {}
    }

    /** Retorna todos os usuários exceto o administrador, mapeados como {@link Cliente}. */
    public static List<Cliente> listarClientes() {
        List<Cliente> lista = new ArrayList<>();
        for (Document doc : collection().find(Filters.ne("email", "admin@oficina.com"))) {
            lista.add(new Cliente(
                doc.getObjectId("_id").toHexString(),
                doc.getString("nome"),
                doc.getString("cpf"),
                doc.getString("telefone"),
                doc.getString("email")
            ));
        }
        return lista;
    }

    private static boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
