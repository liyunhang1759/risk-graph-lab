package com.riskgraph.oracle;

import java.math.BigDecimal;
import java.sql.*;

/**
 * Oracle SCOTT 用户 JDBC 查询示例（6 个渐进式案例）。
 * 连接：jdbc:oracle:thin:@//localhost:1521/orcl  账号 SCOTT/123456
 * 依赖：ojdbc8-19.22.0.0.jar
 */
public class OracleJdbcExamples {

    static final String URL  = "jdbc:oracle:thin:@//localhost:1521/orcl";
    static final String USER = "SCOTT";
    static final String PWD  = "123456";

    static Connection conn() throws SQLException {
        return DriverManager.getConnection(URL, USER, PWD);
    }

    public static void main(String[] args) throws Exception {
        // 统一输出编码为 UTF-8，避免中文乱码（也可运行时加 -Dfile.encoding=UTF-8）
        System.setOut(new java.io.PrintStream(System.out, true, "UTF-8"));
        System.out.println("========== Oracle SCOTT JDBC 查询示例 ==========");
        ex1_basicQuery();
        ex2_conditionQuery();
        ex3_joinQuery();
        ex4_aggregate();
        ex5_preparedStatement();
        ex6_pagination();
        System.out.println("========== 全部完成 ==========");
    }

    /** 示例1：基础查询 —— 遍历 ResultSet */
    static void ex1_basicQuery() throws SQLException {
        System.out.println("\n【示例1】查询 EMP 全部员工（EMPNO / ENAME / SAL）");
        String sql = "SELECT empno, ename, sal FROM emp ORDER BY empno";
        try (Connection c = conn(); Statement st = c.createStatement(); ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                System.out.printf("  %d  %-10s  %s%n",
                        rs.getInt("empno"), rs.getString("ename"), rs.getBigDecimal("sal"));
            }
        }
    }

    /** 示例2：条件查询 —— WHERE + ORDER BY */
    static void ex2_conditionQuery() throws SQLException {
        System.out.println("\n【示例2】查询工资大于 2000 的员工，按工资降序");
        String sql = "SELECT ename, sal, deptno FROM emp WHERE sal > 2000 ORDER BY sal DESC";
        try (Connection c = conn(); Statement st = c.createStatement(); ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                System.out.printf("  %-10s  %s  部门%d%n",
                        rs.getString(1), rs.getBigDecimal(2), rs.getInt(3));
            }
        }
    }

    /** 示例3：关联查询 —— EMP 与 DEPT 内连接 */
    static void ex3_joinQuery() throws SQLException {
        System.out.println("\n【示例3】员工-部门关联查询（EMP JOIN DEPT）");
        String sql = "SELECT e.ename, e.job, d.dname, d.loc " +
                     "FROM emp e JOIN dept d ON e.deptno = d.deptno ORDER BY d.dname, e.ename";
        try (Connection c = conn(); Statement st = c.createStatement(); ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                System.out.printf("  %-10s  %-10s  %-12s  %s%n",
                        rs.getString("ename"), rs.getString("job"),
                        rs.getString("dname"), rs.getString("loc"));
            }
        }
    }

    /** 示例4：聚合统计 —— GROUP BY + 聚合函数 */
    static void ex4_aggregate() throws SQLException {
        System.out.println("\n【示例4】按部门统计人数、平均工资、最高工资");
        String sql = "SELECT d.dname, COUNT(e.empno) AS cnt, " +
                     "ROUND(AVG(e.sal),2) AS avg_sal, MAX(e.sal) AS max_sal " +
                     "FROM dept d LEFT JOIN emp e ON d.deptno = e.deptno " +
                     "GROUP BY d.dname ORDER BY avg_sal DESC NULLS LAST";
        try (Connection c = conn(); Statement st = c.createStatement(); ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                System.out.printf("  %-12s  人数=%d  平均工资=%s  最高工资=%s%n",
                        rs.getString("dname"), rs.getInt("cnt"),
                        rs.getBigDecimal("avg_sal"), rs.getBigDecimal("max_sal"));
            }
        }
    }

    /** 示例5：PreparedStatement 参数化查询（防 SQL 注入，推荐写法） */
    static void ex5_preparedStatement() throws SQLException {
        System.out.println("\n【示例5】参数化查询：指定部门号与最低工资");
        String sql = "SELECT ename, sal FROM emp WHERE deptno = ? AND sal >= ? ORDER BY sal DESC";
        try (Connection c = conn(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, 20);
            ps.setBigDecimal(2, new BigDecimal("1000"));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    System.out.printf("  %-10s  %s%n", rs.getString("ename"), rs.getBigDecimal("sal"));
                }
            }
        }
    }

    /** 示例6：分页查询 —— Oracle 11g 用 ROWNUM（本机是 11g，不支持 12c 的 OFFSET/FETCH） */
    static void ex6_pagination() throws SQLException {
        System.out.println("\n【示例6】分页查询：按工资排序取前 5 名（11g ROWNUM 写法）");
        String sql = "SELECT ename, sal FROM (" +
                     "  SELECT ename, sal, ROWNUM rn FROM (" +
                     "    SELECT ename, sal FROM emp ORDER BY sal DESC" +
                     "  ) WHERE ROWNUM <= 5" +
                     ") ORDER BY rn";
        try (Connection c = conn(); Statement st = c.createStatement(); ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                System.out.printf("  %-10s  %s%n", rs.getString("ename"), rs.getBigDecimal("sal"));
            }
        }
    }
}
