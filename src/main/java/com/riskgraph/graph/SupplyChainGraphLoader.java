package com.riskgraph.graph;

import org.neo4j.driver.*;

import java.sql.*;
import java.util.*;

import static org.neo4j.driver.Values.parameters;

/**
 * 供应链交易图谱加载器（基于商业域 POS 系统 PSI 供销存真实表）。
 *
 * 数据来源：MySQL supply_chain 库（sql/psi_schema.sql）
 * 图模型：
 *   (:Merchant   {id,code,name})  购买方/商户（tenant.id）
 *   (:Supplier   {id,code,name})  供应商
 *   (:WarehouseUnit {id})         仓库单元（互售主体）
 *   (:Merchant)-[:PURCHASE {orderCode,amount,qty,date}]->(:Supplier)   采购（购买方->供应商）
 *   (:WarehouseUnit)-[:TRANSFER {code,amount,date}]->(:WarehouseUnit)  调拨/互售（卖方->买方）
 *
 * 4A倒挂分析：互为买卖方的主体对（A->B 且 B->A），即供应链互售闭环。
 */
public class SupplyChainGraphLoader implements AutoCloseable {
    private final org.neo4j.driver.Driver driver;
    private final String mysqlUrl;
    private final String mysqlUser;
    private final String mysqlPwd;

    public SupplyChainGraphLoader() {
        String uri = com.riskgraph.config.Config.get("neo4j.uri", "bolt://localhost:7687");
        String user = com.riskgraph.config.Config.get("neo4j.user", "neo4j");
        String pwd = com.riskgraph.config.Config.get("neo4j.password", "123456");
        this.driver = GraphDatabase.driver(uri, AuthTokens.basic(user, pwd));
        this.mysqlUrl = com.riskgraph.config.Config.get("mysql.psi.url",
                "jdbc:mysql://localhost:3306/supply_chain?useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true");
        this.mysqlUser = com.riskgraph.config.Config.get("mysql.user", "root");
        this.mysqlPwd = com.riskgraph.config.Config.get("mysql.password", "123456");
    }

    private Connection mysqlConn() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("MySQL 驱动未加载", e);
        }
        return DriverManager.getConnection(mysqlUrl, mysqlUser, mysqlPwd);
    }

    /** 1. 从 psi_merchant 写入购买方节点 */
    public int loadMerchants() throws SQLException {
        List<Map<String, Object>> rows = queryRows(
                "SELECT id, merchant_code AS code, merchant_name AS name FROM psi_merchant");
        String cypher = "UNWIND $rows AS row " +
                "MERGE (m:Merchant {id: row.id}) " +
                "SET m.code = row.code, m.name = row.name";
        writeBatch(cypher, rows);
        System.out.println("购买方节点写入: " + rows.size());
        return rows.size();
    }

    /** 2. 从 psi_supplier 写入供应商节点 */
    public int loadSuppliers() throws SQLException {
        List<Map<String, Object>> rows = queryRows(
                "SELECT id, supplier_code AS code, supplier_name AS name FROM psi_supplier");
        String cypher = "UNWIND $rows AS row " +
                "MERGE (s:Supplier {id: row.id}) " +
                "SET s.code = row.code, s.name = row.name";
        writeBatch(cypher, rows);
        System.out.println("供应商节点写入: " + rows.size());
        return rows.size();
    }

    /** 3. 从 psi_warehouse_merchant_rel + psi_merchant 写入仓库单元节点（key 归一化） */
    public int loadWarehouseUnits() throws SQLException {
        List<Map<String, Object>> rows = queryRows(
                "SELECT r.warehouse_id AS id, m.merchant_name AS owner " +
                "FROM psi_warehouse_merchant_rel r " +
                "JOIN psi_merchant m ON r.merchant_id = m.id");
        String cypher = "UNWIND $rows AS row " +
                "MERGE (w:WarehouseUnit {id: row.id}) " +
                "SET w.owner = row.owner";
        writeBatch(cypher, rows);
        System.out.println("仓库单元节点写入: " + rows.size());
        return rows.size();
    }

    /** 4. 从 psi_purchase_order 写入采购边：Merchant -> Supplier */
    public int loadPurchaseEdges() throws SQLException {
        List<Map<String, Object>> rows = queryRows(
                "SELECT p.id, p.order_code AS orderCode, p.merchant_id AS buyerId, " +
                "p.supplier_id AS supplierId, CAST(p.total_amount AS DECIMAL(18,2)) AS amount, " +
                "p.total_quantity AS qty, DATE_FORMAT(p.order_date,'%Y%m%d') AS dt " +
                "FROM psi_purchase_order p WHERE p.supplier_id IS NOT NULL");
        String cypher = "UNWIND $rows AS row " +
                "MATCH (m:Merchant {id: row.buyerId}), (s:Supplier {id: row.supplierId}) " +
                "MERGE (m)-[r:PURCHASE {id: row.id}]->(s) " +
                "SET r.orderCode = row.orderCode, r.amount = row.amount, " +
                "    r.qty = row.qty, r.dt = row.dt";
        writeBatch(cypher, rows);
        System.out.println("采购边写入: " + rows.size());
        return rows.size();
    }

    /** 5. 从 psi_transfer_order 写入互售边：WarehouseUnit -> WarehouseUnit */
    public int loadTransferEdges() throws SQLException {
        List<Map<String, Object>> rows = queryRows(
                "SELECT t.id, t.transfer_code AS code, t.from_unit_id AS fromId, " +
                "t.to_unit_id AS toId, CAST(t.total_amount AS DECIMAL(18,2)) AS amount, " +
                "DATE_FORMAT(t.transfer_date,'%Y%m%d') AS dt FROM psi_transfer_order t");
        String cypher = "UNWIND $rows AS row " +
                "MATCH (a:WarehouseUnit {id: row.fromId}), (b:WarehouseUnit {id: row.toId}) " +
                "MERGE (a)-[r:TRANSFER {id: row.id}]->(b) " +
                "SET r.code = row.code, r.amount = row.amount, r.dt = row.dt";
        writeBatch(cypher, rows);
        System.out.println("互售边写入: " + rows.size());
        return rows.size();
    }

    /** 4A倒挂分析：找出互售闭环（A->B 且 B->A 的仓库单元对） */
    public void queryInversion() {
        String cypher =
                "MATCH (a:WarehouseUnit)-[r1:TRANSFER]->(b:WarehouseUnit), " +
                "      (b)-[r2:TRANSFER]->(a) " +
                "WHERE a.id < b.id " +
                "RETURN a.id AS aId, a.owner AS aOwner, b.id AS bId, b.owner AS bOwner, " +
                "       r1.amount AS aToB, r2.amount AS bToA " +
                "ORDER BY (r1.amount + r2.amount) DESC";
        try (Session session = driver.session()) {
            List<Record> records = session.readTransaction(tx -> tx.run(cypher).list());
            System.out.println("===== 4A倒挂分析：互售闭环（A↔B）=====");
            if (records.isEmpty()) System.out.println("  （未发现互售闭环）");
            for (Record rec : records) {
                System.out.printf("  %s(单元%d) ⇄ %s(单元%d)  A→B:%s  B→A:%s%n",
                        rec.get("aOwner").asString(), rec.get("aId").asLong(),
                        rec.get("bOwner").asString(), rec.get("bId").asLong(),
                        rec.get("aToB").asDouble(), rec.get("bToA").asDouble());
            }
        }
    }

    /** 图谱总览统计 */
    public void summary() {
        try (Session session = driver.session()) {
            Map<String, Object> stats = session.readTransaction(tx -> {
                Result r = tx.run(
                        "MATCH (m:Merchant) WITH count(m) AS mc " +
                        "MATCH (s:Supplier) WITH mc, count(s) AS sc " +
                        "MATCH (w:WarehouseUnit) WITH mc, sc, count(w) AS wc " +
                        "MATCH ()-[p:PURCHASE]->() WITH mc, sc, wc, count(p) AS pc " +
                        "MATCH ()-[t:TRANSFER]->() " +
                        "RETURN mc, sc, wc, pc, count(t) AS tc");
                return r.single().asMap();
            });
            System.out.println("===== 供应链图谱统计 =====");
            System.out.println("  购买方(Merchant)   = " + stats.get("mc"));
            System.out.println("  供应商(Supplier)   = " + stats.get("sc"));
            System.out.println("  仓库单元(Warehouse)= " + stats.get("wc"));
            System.out.println("  采购边(PURCHASE)   = " + stats.get("pc"));
            System.out.println("  互售边(TRANSFER)   = " + stats.get("tc"));
        }
    }

    // ---- 通用工具 ----
    private List<Map<String, Object>> queryRows(String sql) throws SQLException {
        List<Map<String, Object>> rows = new ArrayList<>();
        try (Connection c = mysqlConn();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            ResultSetMetaData md = rs.getMetaData();
            int cols = md.getColumnCount();
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                for (int i = 1; i <= cols; i++) {
                    Object v = rs.getObject(i);
                    // Neo4j driver 不接受 BigDecimal/java.sql.Date，统一归一化：
                    if (v instanceof java.math.BigDecimal) {
                        v = ((java.math.BigDecimal) v).doubleValue();
                    } else if (v instanceof java.sql.Date) {
                        v = v.toString();
                    } else if (v instanceof java.sql.Timestamp) {
                        v = v.toString();
                    }
                    row.put(md.getColumnLabel(i), v);
                }
                rows.add(row);
            }
        }
        return rows;
    }

    @SuppressWarnings({"unchecked", "rawtypes"})
    private void writeBatch(String cypher, List<Map<String, Object>> rows) {
        if (rows.isEmpty()) return;
        // java.util.HashMap[] 数组供 UNWIND $rows 使用
        java.util.HashMap[] arr = rows.toArray(new java.util.HashMap[0]);
        try (Session session = driver.session()) {
            session.writeTransaction(tx -> {
                tx.run(cypher, parameters("rows", arr)).consume();
                return null;
            });
        }
    }

    @Override
    public void close() {
        driver.close();
    }

    public static void main(String[] args) throws Exception {
        System.out.println("=== 供应链交易图谱加载（PSI 真实表 -> Neo4j）===");
        try (SupplyChainGraphLoader loader = new SupplyChainGraphLoader()) {
            loader.loadMerchants();
            loader.loadSuppliers();
            loader.loadWarehouseUnits();
            loader.loadPurchaseEdges();
            loader.loadTransferEdges();
            loader.summary();
            loader.queryInversion();
        }
    }
}
