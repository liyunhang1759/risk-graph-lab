# Neo4j Community 本地安装与 Neo4jLoader 实测说明

> 状态：**已安装并实测通过**（2026-12-20）
> 实测结果：4 个账户节点 + 1 笔 98000 诈骗转账写入成功，风控关联圈查询返回"王五"。

---

## 一、为什么用「嵌入式」而不是官方 zip 发行包

Neo4j 官方发行包托管在 `dist.neo4j.org`，该域名用 **AWS CloudFront 屏蔽了中国大陆**（返回 403：
`The Amazon CloudFront distribution is configured to block access from your country`）。

- `neo4j.com/artifact.php` 官方下载入口 → 302 跳转到 dist.neo4j.org → 同样 403
- 华为云/阿里云/清华/中科大/腾讯云镜像：**均没有** Neo4j 发行包镜像
- winget 里的 Neo4j Desktop 也是从 dist.neo4j.org 下载，同样被墙

因此采用**嵌入式 Neo4j**（`org.neo4j:neo4j` Maven 依赖），它与官方 Community 版是**同一个内核**，
区别只是没有安装包外壳和 Browser 界面。Bolt 服务、Cypher、存储引擎完全一致，
足以完整运行 Neo4jLoader 和所有 Java/Cypher 代码。

依赖全部走**阿里云 Maven 镜像**下载，速度正常。

---

## 二、已安装组件清单

| 组件 | 版本 | 位置 |
|---|---|---|
| 嵌入式 Neo4j（内核+Bolt服务） | 3.5.35 | `D:\neo4j-embedded\`（打包 fat jar 106MB） |
| Neo4j 数据目录 | — | `D:\neo4j-embedded\data\` |
| Bolt 端口 | **7687** | `127.0.0.1:7687`（监听中） |
| 认证 | 关闭 | 账号密码任意填都能连（配置里是 neo4j/123456） |
| neo4j-java-driver | 4.4.12 | `D:\risk-graph-lab\lib\neo4j-java-driver-4.4.12.jar` |
| reactive-streams（驱动依赖） | 1.0.4 | `D:\risk-graph-lab\lib\reactive-streams-1.0.4.jar` |
| Maven（本项目新装） | 3.9.9 | `D:\maven\apache-maven-3.9.9\` |

---

## 三、一键使用

### 启动服务
双击 `D:\risk-graph-lab\docs\start-neo4j.bat`
- 保持窗口开启 = 服务运行中；关窗口 = 服务停止。

### 运行 Neo4jLoader
双击 `D:\risk-graph-lab\docs\run-neo4jloader.bat`
- 自动编译 Neo4jLoader + VerifyNeo4j，写入数据并查询，最后打印落库验证结果。

### 实测输出
```
账户节点写入完成
转账关系写入完成
===== 高危账户关联圈 =====
  嫌疑人=王五 风险等级=1

Account 节点数 = 4  TRANSFER 关系数 = 1
id=1001 张三 北京 risk=0
id=1002 李四 上海 risk=0
id=1003 王五 上海 risk=1
id=1004 赵六 深圳 risk=2
王五 -[转账 98000.0]-> 赵六  fraud=1
```

---

## 四、踩过的坑（重要）

### 坑 1：Neo4j 官方 CDN 屏蔽中国大陆
- `dist.neo4j.org` 返回 403 CloudFront 错误；无国内镜像。
- 解决：改用嵌入式依赖（Maven 阿里云镜像）。

### 坑 2：驱动 API 版本不匹配（原代码 bug，已修复）
- 原 `Neo4jLoader` 用了 `session.executeWrite()` / `executeRead()`（**Driver 5.x** API）。
- 但 pom 声明的是 driver **4.4.12**（4.x 用 `writeTransaction()` / `readTransaction()`）。
- 现象：编译报"找不到符号"。
- 已修正为 4.x API，并把 `Result` 改为在事务内 `.list()` 消费（4.x 要求）。

### 坑 3：driver 4.4 依赖 reactive-streams
- 现象：运行时 `NoClassDefFoundError: org/reactivestreams/Publisher`。
- 解决：classpath 加入 `reactive-streams-1.0.4.jar`（已放进 lib）。

### 坑 4：版本兼容矩阵
- Neo4j **3.5.35** 是最后支持 **Java 8** 的版本，与本机 JDK 8 匹配。
- driver 4.4.12 与 Neo4j 3.5 的 Bolt 协议兼容（实测可连、可写、可查）。
- 若升级到 Neo4j 4.4/5.x，需 JDK 11/17，届时 driver 也要同步升级。

---

## 五、在 DBeaver 里连接 Neo4j

嵌入式 Neo4j **没有 HTTP 7474 端口**，只有 Bolt 7687。你装的 DBeaver CE 社区版
**不带 Neo4j 驱动**（Neo4j 驱动只在 Lite/Enterprise/Ultimate 版提供），所以 DBeaver 连不了。

可选方案：
1. **Neo4j Browser**（需官方发行包，本环境没有）—— 可视化写 Cypher 最方便，但下载被墙。
2. **Java 程序直连**（本方案）—— Neo4jLoader / VerifyNeo4j 已是现成范例。
3. 若已在 VM 里装了带 Browser 的版本，可让 Browser 连本机 `bolt://<宿主机IP>:7687`
   （需把嵌入式 Bolt 监听地址从 127.0.0.1 改成 0.0.0.0，见下）。

如需远程连接：修改 `start-neo4j.bat`，在 java 命令后加参数指定监听地址：
```
java ... -jar target\neo4j-embedded-server-1.0-SNAPSHOT.jar D:/neo4j-embedded/data 0.0.0.0:7687
```

---

## 六、后续可选

- 装 Neo4j Browser 做可视化（可尝试从 GitHub 第三方镜像或代理下载发行包）。
- 把 MySQL 的 6 账户 + 7 交易用 Spark 抽出来，批量写进 Neo4j（扩展 Neo4jLoader）。
- 图算法：PageRank 找关键账户、最短路径找洗钱链路。
