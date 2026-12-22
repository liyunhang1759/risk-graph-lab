# 虚拟机 / Hive 鉴权 / Oracle 乱码 —— 一次说清

> 2026-12-20 实测记录，对应你的四个问题。

---

## 问题 1：能用"代理"运行 VM 吗？会拉爆内存 CPU 吗？

### 能，用 vmrun 命令行即可（不需要点开 VMware 界面）

你的虚拟机压缩包已从 U 盘拷到 `D:\sql-workspace\linux.part1.rar` / `part2.rar`，
我已解压到 **`D:\vm-linux\linux\`**，主配置文件：`D:\vm-linux\linux\node100.vmx`。

**常用命令**（在 CMD 或 PowerShell 里跑，路径带引号）：

```bat
REM 启动（nogui = 不弹 VMware 窗口，后台运行）
"D:\VMware\vmrun.exe" start "D:\vm-linux\linux\node100.vmx" nogui

REM 查看运行中虚拟机
"D:\VMware\vmrun.exe" list

REM 关机（要输入虚拟机的 root 密码）
"D:\VMware\vmrun.exe" stop "D:\vm-linux\linux\node100.vmx" root 密码 hard

REM 挂起 / 恢复
"D:\VMware\vmrun.exe" suspend "D:\vm-linux\linux\node100.vmx"
"D:\VMware\vmrun.exe" start "D:\vm-linux\linux\node100.vmx" nogui
```

> 这就是"用脚本控制虚拟机"——所谓"代理"跑 VM 就是这么回事。
> 已封装成 `docs\sql-lab\vm-control.bat`，双击选菜单即可。

### 资源占用实测：不会拉爆

| 项目 | 数值 |
|---|---|
| 虚拟机配置 | CentOS 64 位，**2GB 内存 + 4 核 CPU**（从 vmx 读出） |
| 本机总内存 | 23.3 GB |
| 启动前可用 | 约 10.2 GB |
| 启动后可用 | **约 9.6 GB**（vmware-vmx 进程实际只占 914MB） |
| 结论 | 占用远低于上限，Spark/DBeaver/MySQL 全开也绰绰有余 |

**建议**：Hadoop 伪分布式默认配置就适合 2GB 内存的虚拟机，不用改。如果你后面要在这台 VM 上再开 Spark on YARN，把 vmx 里的 `memsize` 从 2048 调到 3072（3GB）也仍然安全——本机还有 9.6GB 空闲。

### 一个已知问题：拿不到虚拟机 IP

`vmrun getGuestIPAddress` 报错 **"VMware Tools are not running"**——这台 VM 没装/没启动 VMware Tools，所以命令行拿不到 IP。解决办法二选一：

- **方法 A（推荐，最简单）**：打开 VMware 图形界面，虚拟机屏幕会直接显示 IP；或登录后 `ifconfig` / `ip addr` 查。
- **方法 B**：NAT 网段网关是 `192.168.36.1`（VMnet8），虚拟机大概率是 `192.168.36.128` 左右，用 `ping 192.168.36.128` 探一下。

---

## 问题 2：连 127.0.0.1:10001 不知道账号密码？bat 要一直开着吗？

### 账号密码：随便填，或留空

ThriftServer 启动时**没开任何鉴权**（本地模式默认如此）。我用 Hive JDBC 实测：
- 用户名：空 或 `root` 都行
- 密码：空 或随便填都行

**DBeaver 里**：新建连接 → Apache Hive → 主机 `127.0.0.1`、端口 `10001` → 用户名留空、密码留空 → 测试连接即可通过。

### bat 窗口：是的，必须一直开着

`start-thriftserver.bat` 启动的是**前台常驻进程**——那个黑窗口就是 ThriftServer 本身。

- **窗口开着** = Spark 服务在跑 = DBeaver 能连
- **按任意键 / 关窗口** = 服务停止 = DBeaver 立刻断开

这跟 MySQL/Oracle 不一样（它们是后台服务，开机自启）。如果你嫌窗口碍事，有两个办法：

1. **最小化窗口**：不影响服务，最省事。
2. **改成后台服务**：用 `vb` 脚本隐藏窗口启动（需要的话我可以帮你写）。

> 当前状态：ThriftServer 正在运行，端口 10001 监听中，你可以直接去 DBeaver 连。

---

## 问题 3：DBeaver 连 Oracle 的 schema 乱码，要换驱动吗？

### 结论：不是换驱动，是给驱动补一个 jar（orai18n）

**根因**：你的 Oracle 是 **ZHS16GBK** 字符集（我查了 `NLS_CHARACTERSET=ZHS16GBK`）。
DBeaver 自带的 Oracle 驱动没包含 `orai18n.jar`，导致元数据（中文表名、列名、注释）显示乱码。

**注意**：schema 名本身是英文（ANONYMOUS、HR、SCOTT、BI_DM 等），不会乱码；乱码的是里面的中文对象名/注释。

### 解决办法：把 orai18n.jar 加入 DBeaver 的 Oracle 驱动

我已经把 jar 放在 `D:\risk-graph-lab\lib\orai18n-19.22.0.0.jar`。在 DBeaver 里操作：

1. 菜单 **窗口 → 首选项 → 连接 → 驱动器 → Oracle**
2. 选中你正在用的 Oracle 驱动（如 "Oracle Thin"），点 **编辑**
3. 切到 **库（Libraries）** 标签
4. 点 **添加文件**，选择 `D:\risk-graph-lab\lib\orai18n-19.22.0.0.jar`
5. 确定 → **断开并重新连接** Oracle → 中文应该正常了

> 如果版本对不上（你的 Oracle 是 11g），也可以下载 11.2 版本的 orai18n：
> `https://repo1.maven.org/maven2/com/oracle/database/nls/orai18n/12.1.0.2/orai18n-12.1.0.2.jar`
> 但 19c 的 jar 通常向后兼容，先试现有的。

### 如果还乱码：检查连接编码设置

DBeaver 连接属性里（编辑连接 → 连接设置 → 高级）：
- 找到 **"Character encoding"** 或 **"Use Unicode"**，设为 `UTF-8`
- 或在连接属性加：`oracle.jdbc.defaultNChar=true`

DBeaver 自身 JVM 已经是 UTF-8（`dbeaver.ini` 里有 `-Dfile.encoding=UTF-8`），所以问题 99% 在缺 orai18n。

---

## 问题 4（补充）：VM 里的 Hadoop/Azkaban 怎么和本机配合

| 环境 | 内存 | 用途 |
|---|---|---|
| 本机 Spark 本地模式 | 1GB 左右 | 日常写 SQL、练 PySpark、分层转换（快） |
| VM 里的 CentOS + Hadoop + Azkaban | 2GB | 体验真 HDFS / Hive on MapReduce / Azkaban 调度 |

两套独立，不必合并。同一份 SQL 代码，把路径从 `file:///D:/...` 换成 `hdfs://node100:9000/...` 就能从本机搬到 VM 集群。等你确认 VM 里的 IP 和 Hadoop 状态，我可以帮你把 `layered_etl.py` 改出一份 HDFS 版本。
