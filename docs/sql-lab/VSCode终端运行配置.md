# VSCode 终端运行 .java / .py / .bat 配置说明

## 一、核心概念：终端就是系统 Shell

VSCode 的集成终端（ terminal ）本质上就是 Windows 的 CMD / PowerShell，它运行在你的用户账户下，
继承系统的环境变量。所以"配置"分三层：

| 层次 | 在哪配 | 作用范围 |
|---|---|---|
| 系统环境变量 | Windows 系统属性 → 环境变量 | 所有程序、所有终端 |
| VSCode 工作区配置 | `.vscode/settings.json` | 只在打开本项目时生效 |
| VSCode 任务 | `.vscode/tasks.json` | 一键运行，不用手敲命令 |

本项目已为你写好 `.vscode/settings.json` 和 `.vscode/tasks.json`，打开项目即可用。

## 二、环境实测结果

| 组件 | 实际路径 | 状态 |
|---|---|---|
| JDK 8 | `C:\Program Files\Java\jdk1.8.0_202` | 已安装 |
| Python 3.10 虚拟环境 | `D:\risk-graph-lab\.venv310\Scripts\python.exe` | 已安装 |
| Spark 3.3.2 | `D:\spark\spark-3.3.2-bin-hadoop3` | 已安装 |
| Maven 3.9.9 | `D:\maven\apache-maven-3.9.9\bin\mvn.cmd` | 已安装（**不在 PATH 里**） |
| winutils.exe | `D:\hadoop\bin\winutils.exe` | 已安装 |

注意：Maven 本体在 `D:\maven\apache-maven-3.9.9`，不是 `D:\maven` 根目录。
之前在 IDEA 里把 Maven 项目填成 `D:\maven` 是错的，正确做法是填含 `pom.xml` 的 `D:\risk-graph-lab`。

## 三、settings.json 做了什么

```json
"java.home"                      指向 JDK 8，VSCode Java 扩展据此定位编译器
"python.defaultInterpreterPath"  指向 .venv310，按 Ctrl+Shift+P → Python: Select Interpreter 可切换
"terminal.integrated.env.windows" 给 VSCode 终端注入 JAVA_HOME / HADOOP_HOME / PYSPARK_PYTHON 等变量
"terminal.integrated.defaultProfile.windows": "Command Prompt"  默认用 CMD，避免 PowerShell 执行策略问题
```

改完配置后，**关掉旧终端、重新开一个**才生效（环境变量在终端启动时读取）。

## 四、三种文件怎么跑

### 1. .bat 批处理（最简单）

终端里（CMD）：
```
cd /d D:\risk-graph-lab
docs\sql-lab\run-pyspark.bat
```
或者直接用 VSCode 任务：菜单 `终端 → 运行任务 → 运行 PySpark 一键脚本 (bat)`。

脚本内部已设置好 Java / Python / Hadoop 环境，并调用 `.venv310` 跑 `pyspark_demo.py`。
脚本末尾有 `pause`，跑完停在"按任意键继续"是正常的。

### 2. .py Python 脚本

终端里用虚拟环境的 python 显式运行：
```
D:\risk-graph-lab\.venv310\Scripts\python.exe docs\sql-lab\layered_etl.py
```
或者用任务：`终端 → 运行任务 → 运行当前 Python 文件 (venv310)`，它会自动把编辑器里打开的文件传给 python。

PySpark 脚本必须走 `run-pyspark.bat` 或 `run-supplychain.bat`，因为需要 PYTHONPATH / PYSPARK_PYTHON / HADOOP_HOME，
普通 `python xxx.py` 直接跑会找不到 pyspark 包。

### 3. .java Java 程序

单文件方式（适合 JShell / JDBC 示例这种小程序）：
```
javac -encoding UTF-8 OracleJdbcExamples.java
java -cp .;D:\risk-graph-lab\lib\ojdbc8-19.22.0.0.jar OracleJdbcExamples
```
或者用任务：`运行任务 → 编译当前 Java 文件 (javac)`，再 `运行任务 → 运行 Java 类`。

Maven 项目方式（推荐，本项目pom.xml已配好所有依赖）：
```
D:\maven\apache-maven-3.9.9\bin\mvn.cmd -f D:\risk-graph-lab\pom.xml clean package
```
或者用任务：`运行任务 → Maven 打包 (mvn package)`。

## 五、常见问题

1. **"javac 不是内部或外部命令"**：说明 PATH 里没有 JDK 的 bin。新开的终端用
   `set PATH=C:\Program Files\Java\jdk1.8.0_202\bin;%PATH%`，或确认系统环境变量已配。
2. **PowerShell 里执行 bat 要加 `.\` 前缀**：如 `.\run-pyspark.bat`。本项目已把默认终端设为 CMD，此问题不存在。
3. **Python 包找不到**：确认用的是 `.venv310` 的 python，不是系统 python。
4. **改了配置没生效**：关掉终端重开；Java 扩展改了 `java.home` 后重载窗口（`Ctrl+Shift+P → Developer: Reload Window`）。
5. **中文乱码**：bat 里已 `chcp 65001` 切 UTF-8；Java 编译加 `-encoding UTF-8`。
