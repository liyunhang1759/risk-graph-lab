# MySQL 8 免安装版安装手册（Windows）

> 目标：本机安装 MySQL 8.0.28，root 密码设为 `123456`，创建 `risk_graph` 库并导入风控图谱模拟数据，供 DBeaver 和 Java JDBC 连接。

---

## 一、安装方式说明

采用**免安装版（ZIP）**，优点：不写系统注册表（除服务项）、不捆绑多余组件、路径清晰、卸载方便。

- 安装包：`D:\mysql8\mysql-8.0.28-winx64.zip`（约 220MB，已下载）
- 解压目标：`D:\mysql8\mysql-8.0.28-winx64`
- 数据目录：`D:\mysql8\mysql-8.0.28-winx64\data`
- 端口：3306
- root 密码：`123456`

---

## 二、安装状态：✅ 已于 2026-12-20 全部完成并验证

以下为实际完成结果（无需再手动执行）：

| 项目 | 状态 |
|---|---|
| 安装包 | `D:\mysql8\mysql-8.0.28-winx64.zip`（222MB，华为云镜像下载） |
| 解压目录 | `D:\mysql8\mysql-8.0.28-winx64\` |
| 数据目录 | `D:\mysql8\mysql-8.0.28-winx64\data\`（已初始化） |
| Windows 服务 | **MySQL8，Running，自动启动** |
| root 密码 | **123456**（mysql_native_password） |
| 数据库 | risk_graph，4 张表，6 账户 + 7 笔交易 |
| Java JDBC | 已实测连接成功 |

验证命令与结果：
```bash
D:\mysql8\mysql-8.0.28-winx64\bin\mysql -u root -p123456 -e "SELECT VERSION(), @@port;"
# 8.0.28  3306
```

---

### 附录：如需重装，手动步骤（脚本备查）
1. 解压 zip 到 `D:\mysql8\`（生成 `mysql-8.0.28-winx64` 文件夹）。
2. 管理员运行 `install-mysql.bat`：复制 my.ini → `mysqld --initialize-insecure` → 安装服务 → 启动。
3. 运行 `set-root-password.bat`：改 root 密码为 123456 → 建 risk_graph → 导入数据。

> 注意：`--defaults-file` 必须是 mysqld 的第一个参数，否则报 `unknown variable`。
> 若服务启动失败（1067），删除 data 目录后重新初始化。

---

## 三、DBeaver 连接配置

1. 新建连接 → MySQL
2. 主机 `localhost`，端口 `3306`，数据库 `risk_graph`
3. 用户名 `root`，密码 `123456`
4. 驱动：MySQL Connector/J 8.x（DBeaver 会自动下载，或指向 `D:\risk-graph-lab\lib\mysql-connector-j-8.2.0.jar`）
5. 测试连接 → 绿色即成功

---

## 四、Java JDBC 连接信息（已同步到 application.properties）

| 项目 | 值 |
|---|---|
| URL | `jdbc:mysql://localhost:3306/risk_graph?useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true` |
| 用户 | root |
| 密码 | 123456 |
| 驱动类 | com.mysql.cj.jdbc.Driver |
| jar | `D:\risk-graph-lab\lib\mysql-connector-j-8.2.0.jar` |

---

## 五、常见问题

- **服务启动失败（1067）**：多因 data 目录残留，删除 `data` 文件夹后重新运行 install-mysql.bat。
- **Access denied for root**：说明初始化时不是无密码模式，用 `--skip-grant-tables` 重置，或重跑脚本。
- **中文乱码**：my.ini 已配 utf8mb4，命令行窗口执行 `chcp 65001` 切 UTF-8。
- **卸载**：管理员运行 `mysqld --remove MySQL8`，删除 `D:\mysql8` 目录即可。
