package com.riskgraph.graph;

import org.neo4j.driver.*;

/** 验证 Neo4jLoader 写入的数据真实落库 */
public class VerifyNeo4j {
    public static void main(String[] a) {
        Driver d = GraphDatabase.driver("bolt://localhost:7687",
                AuthTokens.basic("neo4j", "123456"));
        try (Session s = d.session()) {
            int nodes = s.readTransaction(tx -> tx.run("MATCH (n:Account) RETURN count(n) AS c").single().get("c").asInt());
            int rels = s.readTransaction(tx -> tx.run("MATCH ()-[r:TRANSFER]->() RETURN count(r) AS c").single().get("c").asInt());
            System.out.println("Account 节点数 = " + nodes + "  TRANSFER 关系数 = " + rels);
            System.out.println("=== 全部账户 ===");
            s.readTransaction(tx -> tx.run("MATCH (a:Account) RETURN a.id AS id, a.name AS name, a.city AS city, a.risk AS risk ORDER BY a.id").list())
                    .forEach(r -> System.out.printf("  id=%d %s %s risk=%d%n", r.get("id").asLong(), r.get("name").asString(), r.get("city").asString(), r.get("risk").asInt()));
            System.out.println("=== 转账链路 ===");
            s.readTransaction(tx -> tx.run("MATCH (a:Account)-[r:TRANSFER]->(b:Account) RETURN a.name AS src, b.name AS dst, r.amount AS amt, r.fraud AS fraud").list())
                    .forEach(r -> System.out.printf("  %s -[转账 %s]-> %s  fraud=%d%n", r.get("src").asString(), r.get("amt").asDouble(), r.get("dst").asString(), r.get("fraud").asInt()));
        }
        d.close();
    }
}
