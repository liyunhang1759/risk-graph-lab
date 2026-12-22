package com.riskgraph.jdbc;

import com.riskgraph.config.Config;

import java.io.InputStream;
import java.sql.*;
import java.util.Properties;

/**
 * JDBC 连接工具类：同时支持 MySQL 与 Oracle。
 * 演示 JDBC 六步流程：加载驱动 -> 获取连接 -> 创建 Statement -> 执行 SQL -> 处理结果 -> 关闭资源。
 */
public final class JdbcUtil {

    private JdbcUtil() {}

    /** 根据数据库类型返回连接 */
    public static Connection getConnection(DbType type) throws SQLException {
        switch (type) {
            case MYSQL:
                return DriverManager.getConnection(
                        Config.get("mysql.url"),
                        Config.get("mysql.user"),
                        Config.get("mysql.password"));
            case ORACLE:
                return DriverManager.getConnection(
                        Config.get("oracle.url"),
                        Config.get("oracle.user"),
                        Config.get("oracle.password"));
            default:
                throw new IllegalArgumentException("不支持的数据库类型: " + type);
        }
    }

    /** 测试连通性并打印数据库版本 */
    public static void testConnection(DbType type) {
        String sql = type == DbType.MYSQL ? "SELECT VERSION()" : "SELECT * FROM v$version";
        try (Connection conn = getConnection(type);
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            System.out.println("[" + type + "] 连接成功！");
            while (rs.next()) {
                System.out.println("  " + rs.getString(1));
            }
        } catch (SQLException e) {
            System.err.println("[" + type + "] 连接失败: " + e.getMessage());
        }
    }

    /** 演示 PreparedStatement 参数化查询（防 SQL 注入） */
    public static void queryByRiskLevel(DbType type, int level) {
        String sql = "SELECT account_id, name, city, risk_level FROM account WHERE risk_level = ?";
        try (Connection conn = getConnection(type);
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, level);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    System.out.printf("  id=%d name=%s city=%s risk=%d%n",
                            rs.getLong("account_id"), rs.getString("name"),
                            rs.getString("city"), rs.getInt("risk_level"));
                }
            }
        } catch (SQLException e) {
            System.err.println("查询失败: " + e.getMessage());
        }
    }
}
