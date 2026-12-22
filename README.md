# 风控交易图谱实验室 (Risk Graph Lab)

模拟的风控交易图谱项目，演示技术链路：**JDBC 取数（MySQL/Oracle）→ SparkSQL 建模点表边表 → Neo4j 图分析**。

## 目录结构

```
risk-graph-lab/
├── pom.xml                          # Maven 依赖（兼容 Java 8）
├── sql/
│   ├── mysql_schema.sql             # MySQL 建表 + 模拟数据
│   └── oracle_schema.sql            # Oracle 等价建表脚本
├── src/main/
│   ├── java/com/riskgraph/
│   │   ├── app/Main.java            # 菜单入口
│   │   ├── config/Config.java       # 配置读取
│   │   ├── model/                   # Account / Transaction 实体
│   │   ├── jdbc/                    # JdbcUtil / JdbcDemo（MySQL+Oracle）
│   │   ├── spark/RiskGraphBuilder.java  # SparkSQL 构建点表边表
│   │   └── graph/Neo4jLoader.java   # Neo4j 写入与查询
│   └── resources/application.properties  # 数据库/图库连接配置
```

## 环境要求

- **JDK 8**（当前机器只有 JRE 1.8，需安装 JDK，见下方说明）
- Maven 3.x（VSCode Java 扩展内置，或单独安装）
- MySQL 8.x / Oracle 19c（已安装）
- Neo4j 5.x（可选，运行图模块时需要）

## 快速开始

1. 修改 `src/main/resources/application.properties` 中的数据库账号密码。
2. 初始化数据：在 MySQL 执行 `sql/mysql_schema.sql`。
3. 编译打包：
   ```bash
   mvn clean package
   ```
4. 运行：
   ```bash
   java -jar target/risk-graph-lab-1.0-SNAPSHOT.jar
   ```
   按菜单选择模块（1=JDBC，2=SparkSQL，3=Neo4j）。

## 关于 JDK 与 VSCode

本机 `java -version` 显示 1.8，但 `JAVA_HOME` 为空、`javac` 不可用，说明只装了 JRE。
要编译运行 Java 程序，需要安装 **JDK 8** 并在 VSCode 中安装扩展 **Extension Pack for Java**。
VSCode 自带 Maven 与调试器，完全可以运行 Java，无需额外 IDE。

## 真实业务域：供应链交易图谱（2026-12-20 新增，已实测）

从商业域 POS 系统 PSI 供销存真实表结构改造而来，取代早期模拟数据。

| 资产 | 位置 | 说明 |
|---|---|---|
| 建表 SQL | `sql/psi_schema.sql` | 7 张 PSI 真实表（保留原表名/字段名），MySQL `supply_chain` 库，含 99991231/0000 格式 |
| 图谱加载器 | `src/main/java/com/riskgraph/graph/SupplyChainGraphLoader.java` | JDBC 读 PSI 表 → Neo4j 建点边 → 4A 倒挂分析 |
| 一键运行 | `docs/run-supplychain.bat` | 编译并运行（需先启动 MySQL + Neo4j） |
| 需求文档 | `docs/contract/需求规格说明书.docx` | SRS 范式，8 章 8 表 |
| 接口文档 | `docs/contract/接口规范.docx` | AIIP 总线 HTTP 接口，12 表 |
| 接口脚本 | `docs/api/supplychain-inversion-http.js` | https→http 上 AIIP 总线的二次封装 |

图模型：`Merchant/Supplier/WarehouseUnit`（点）+ `PURCHASE/TRANSFER`（边）。
实测结果：4 购买方 + 4 供应商 + 4 仓库单元，7 采购边 + 6 互售边，识别 2 组 4A 倒挂闭环（北京⇄上海、深圳⇄广州）。
详见 `docs/Neo4j安装与实测说明.md` 与 `docs/api/supplychain-api-spec.md`。
