package com.riskgraph.app;

import com.riskgraph.graph.Neo4jLoader;
import com.riskgraph.jdbc.JdbcDemo;
import com.riskgraph.spark.RiskGraphBuilder;

import java.util.Scanner;

/** 项目统一入口：按菜单选择要运行的模块 */
public class Main {
    public static void main(String[] args) {
        System.out.println("========== 风控交易图谱实验室 ==========");
        System.out.println("1. JDBC 连接测试（MySQL / Oracle）");
        System.out.println("2. SparkSQL 构建点表边表");
        System.out.println("3. Neo4j 图写入与查询");
        System.out.println("0. 退出");
        System.out.print("请选择: ");

        Scanner sc = new Scanner(System.in);
        String choice = sc.hasNextLine() ? sc.nextLine().trim() : "0";
        switch (choice) {
            case "1":
                JdbcDemo.main(args);
                break;
            case "2":
                RiskGraphBuilder.main(args);
                break;
            case "3":
                try (Neo4jLoader loader = new Neo4jLoader()) {
                    loader.loadAccounts();
                    loader.loadTransfers();
                    loader.queryRiskRing();
                }
                break;
            case "0":
            default:
                System.out.println("已退出");
        }
    }
}
