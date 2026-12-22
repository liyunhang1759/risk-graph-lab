package com.riskgraph.graph;

import com.riskgraph.config.Config;
import org.neo4j.driver.*;

import static org.neo4j.driver.Values.parameters;

/**
 * 用 Neo4j Java Driver 写入并查询风控图谱。
 * 数据模型: (:Account)-[:TRANSFER]->(:Account), (:Account)-[:LOGIN]->(:Device)
 */
public class Neo4jLoader implements AutoCloseable {
    private final Driver driver;

    public Neo4jLoader() {
        driver = GraphDatabase.driver(
                Config.get("neo4j.uri", "bolt://localhost:7687"),
                AuthTokens.basic(
                        Config.get("neo4j.user", "neo4j"),
                        Config.get("neo4j.password", "123456")));
    }

    /** 批量写入账户节点 */
    public void loadAccounts() {
        String cypher =
            "UNWIND $rows AS row " +
            "MERGE (a:Account {id: row.id}) " +
            "SET a.name = row.name, a.city = row.city, a.risk = row.risk";
        try (Session session = driver.session()) {
            // driver 4.x 用 writeTransaction（5.x 才改名 executeWrite）
            session.writeTransaction(tx -> {
                tx.run(cypher, parameters("rows", new java.util.HashMap[]{
                    new java.util.HashMap<String,Object>() {{ put("id", 1001L); put("name","张三"); put("city","北京"); put("risk",0); }},
                    new java.util.HashMap<String,Object>() {{ put("id", 1002L); put("name","李四"); put("city","上海"); put("risk",0); }},
                    new java.util.HashMap<String,Object>() {{ put("id", 1003L); put("name","王五"); put("city","上海"); put("risk",1); }},
                    new java.util.HashMap<String,Object>() {{ put("id", 1004L); put("name","赵六"); put("city","深圳"); put("risk",2); }}
                })).consume();
                return null;
            });
            System.out.println("账户节点写入完成");
        }
    }

    /** 写入转账关系 */
    public void loadTransfers() {
        String cypher =
            "MATCH (a:Account {id:$src}), (b:Account {id:$dst}) " +
            "MERGE (a)-[r:TRANSFER {txId:$txId}]->(b) " +
            "SET r.amount = $amount, r.fraud = $fraud";
        try (Session session = driver.session()) {
            session.writeTransaction(tx -> {
                tx.run(cypher, parameters("src", 1003L, "dst", 1004L,
                        "txId", 5003L, "amount", 98000.0, "fraud", 1)).consume();
                return null;
            });
            System.out.println("转账关系写入完成");
        }
    }

    /** 风控查询：找出 3 跳内与高危账户相连的账户 */
    public void queryRiskRing() {
        String cypher =
            "MATCH (a:Account {risk:2})<-[r:TRANSFER*1..3]-(s:Account) " +
            "RETURN DISTINCT s.name AS suspect, s.risk AS risk ORDER BY risk DESC";
        try (Session session = driver.session()) {
            // 4.x：在 readTransaction 内消费完 Result（务必在事务内 list()）
            java.util.List<Record> records = session.readTransaction(tx ->
                    tx.run(cypher).list());
            System.out.println("===== 高危账户关联圈 =====");
            for (Record rec : records) {
                System.out.println("  嫌疑人=" + rec.get("suspect").asString()
                        + " 风险等级=" + rec.get("risk").asInt());
            }
        }
    }

    @Override
    public void close() {
        driver.close();
    }

    public static void main(String[] args) {
        try (Neo4jLoader loader = new Neo4jLoader()) {
            loader.loadAccounts();
            loader.loadTransfers();
            loader.queryRiskRing();
        }
    }
}
