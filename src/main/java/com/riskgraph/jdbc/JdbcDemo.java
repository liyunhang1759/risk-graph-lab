package com.riskgraph.jdbc;

/** JDBC 连接演示入口 */
public class JdbcDemo {
    public static void main(String[] args) {
        System.out.println("=== 测试 MySQL 连接 ===");
        JdbcUtil.testConnection(DbType.MYSQL);
        System.out.println("  查询高危账户(risk_level=2):");
        JdbcUtil.queryByRiskLevel(DbType.MYSQL, 2);

        System.out.println("\n=== 测试 Oracle 连接 ===");
        JdbcUtil.testConnection(DbType.ORACLE);
        System.out.println("  查询高危账户(risk_level=2):");
        JdbcUtil.queryByRiskLevel(DbType.ORACLE, 2);
    }
}
