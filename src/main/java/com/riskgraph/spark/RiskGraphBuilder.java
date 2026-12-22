package com.riskgraph.spark;

import com.riskgraph.config.Config;
import org.apache.spark.sql.Dataset;
import org.apache.spark.sql.Row;
import org.apache.spark.sql.SparkSession;

import java.util.HashMap;
import java.util.Map;

/**
 * 用 SparkSQL 把关系表建模成图谱的点表与边表。
 * 点表: vertices(id, name, city, riskLevel, type)
 * 边表: edges(src, dst, relation, amount, fraud)
 */
public class RiskGraphBuilder {

    public static void main(String[] args) {
        SparkSession spark = SparkSession.builder()
                .appName(Config.get("spark.app.name", "RiskGraphBuilder"))
                .master(Config.get("spark.master", "local[*]"))
                .getOrCreate();

        spark.sparkContext().setLogLevel("WARN");

        Map<String, String> jdbc = new HashMap<>();
        jdbc.put("user", Config.get("mysql.user"));
        jdbc.put("password", Config.get("mysql.password"));
        jdbc.put("driver", Config.get("mysql.driver", "com.mysql.cj.jdbc.Driver"));
        String url = Config.get("mysql.url");

        // 1. 读取 MySQL 表
        Dataset<Row> accounts = spark.read().jdbc(url, "account", jdbc);
        Dataset<Row> txns = spark.read().jdbc(url, "transaction_log", jdbc);
        Dataset<Row> logins = spark.read().jdbc(url, "login_log", jdbc);

        accounts.createOrReplaceTempView("v_account");
        txns.createOrReplaceTempView("v_tx");
        logins.createOrReplaceTempView("v_login");

        // 2. SparkSQL 构建点表：账户节点 + 设备节点
        Dataset<Row> vertices = spark.sql(
            "SELECT CAST(account_id AS STRING) AS id, name, city, " +
            "CAST(risk_level AS INT) AS risk_level, 'Account' AS type FROM v_account " +
            "UNION ALL " +
            "SELECT device_id AS id, device_type AS name, ip AS city, 0 AS risk_level, 'Device' AS type FROM v_login"
        );

        // 3. SparkSQL 构建边表：转账边 + 登录边
        Dataset<Row> edges = spark.sql(
            "SELECT CAST(src_account AS STRING) AS src, CAST(dst_account AS STRING) AS dst, " +
            "'TRANSFER' AS relation, amount, fraud FROM v_tx " +
            "UNION ALL " +
            "SELECT CAST(account_id AS STRING) AS src, device_id AS dst, " +
            "'LOGIN' AS relation, CAST(0 AS DECIMAL(18,2)) AS amount, 0 AS fraud FROM v_login"
        );

        System.out.println("===== 点表 (vertices) =====");
        vertices.show(20, false);
        System.out.println("===== 边表 (edges) =====");
        edges.show(20, false);

        // 4. 落盘为 Parquet，供后续导入图库或图算法使用
        vertices.write().mode("overwrite").parquet("data/output/vertices");
        edges.write().mode("overwrite").parquet("data/output/edges");

        // 5. 简单风控统计：高危账户涉及的转账金额
        Dataset<Row> riskSummary = spark.sql(
            "SELECT a.name, SUM(t.amount) AS total, MAX(t.fraud) AS hit_fraud " +
            "FROM v_tx t JOIN v_account a ON t.src_account = a.account_id " +
            "WHERE a.risk_level >= 1 GROUP BY a.name ORDER BY total DESC"
        );
        System.out.println("===== 高危账户资金流向 =====");
        riskSummary.show(20, false);

        spark.stop();
    }
}
