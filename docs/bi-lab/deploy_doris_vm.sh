#!/bin/bash
# ============================================================
# Apache Doris 单机版部署脚本（在 VMware CentOS/Linux 虚拟机内执行）
# 用途：BI 报表学习环境，单 FE + 单 BE，单副本
# 前置：虚拟机已联网，JDK17+，至少 4G 内存、20G 磁盘
# 用法：bash deploy_doris_vm.sh
# ============================================================
set -e

DORIS_VERSION="2.1.10"
DORIS_HOME="/opt/doris"
PKG="apache-doris-${DORIS_VERSION}-bin-x64.tar.gz"
# 阿里云镜像加速（国内可下载）
URL="https://apache-doris-releases.oss-accelerate.aliyuncs.com/${PKG}"

echo "========== 1. 安装依赖 =========="
sudo yum install -y wget mysql java-17-openjdk java-17-openjdk-devel 2>/dev/null || \
sudo apt-get update && sudo apt-get install -y wget mysql-client openjdk-17-jdk 2>/dev/null
java -version

echo "========== 2. 系统参数 =========="
sudo bash -c 'echo "* soft nofile 1000000" >> /etc/security/limits.conf'
sudo bash -c 'echo "* hard nofile 1000000" >> /etc/security/limits.conf'
sudo bash -c 'echo "vm.max_map_count = 2000000" >> /etc/sysctl.conf'
sudo sysctl -p || true

echo "========== 3. 下载 Doris =========="
cd /opt
if [ ! -f "$PKG" ]; then
  wget -c "$URL" || {
    echo "阿里云镜像失败，尝试官网："
    wget -c "https://apache-doris-releases.oss-accelerate.aliyuncs.com/${PKG}"
  }
fi
tar -xzf "$PKG"
mv "apache-doris-${DORIS_VERSION}-bin-x64" "$DORIS_HOME" 2>/dev/null || true
ls -la "$DORIS_HOME"

echo "========== 4. 配置 FE =========="
FE_IP=$(hostname -I | awk '{print $1}')
echo "虚拟机 IP: $FE_IP"
sed -i "s|^# priority_networks =.*|priority_networks = ${FE_IP}/24|" "$DORIS_HOME/fe/conf/fe.conf"
grep -q "priority_networks" "$DORIS_HOME/fe/conf/fe.conf" || \
  echo "priority_networks = ${FE_IP}/24" >> "$DORIS_HOME/fe/conf/fe.conf"
export JAVA_HOME=$(dirname $(dirname $(readlink -f $(which java))))
echo "JAVA_HOME=$JAVA_HOME"

echo "========== 5. 启动 FE =========="
"$DORIS_HOME/fe/bin/start_fe.sh" --daemon
sleep 20
mysql -uroot -P9030 -h127.0.0.1 -e "SHOW FRONTENDS\G" || echo "FE 尚未就绪，稍后重试"

echo "========== 6. 配置并启动 BE =========="
sed -i "s|^# priority_networks =.*|priority_networks = ${FE_IP}/24|" "$DORIS_HOME/be/conf/be.conf"
grep -q "priority_networks" "$DORIS_HOME/be/conf/be.conf" || \
  echo "priority_networks = ${FE_IP}/24" >> "$DORIS_HOME/be/conf/be.conf"
"$DORIS_HOME/be/bin/start_be.sh" --daemon
sleep 15

echo "========== 7. 注册 BE 到 FE =========="
mysql -uroot -P9030 -h127.0.0.1 -e "ALTER SYSTEM ADD BACKEND '${FE_IP}:9050';"
sleep 10
mysql -uroot -P9030 -h127.0.0.1 -e "SHOW BACKENDS\G"

echo "========== 8. 验证 =========="
mysql -uroot -P9030 -h127.0.0.1 -e "
SELECT host, \`join\`, alive FROM frontends();
SELECT host, alive FROM backends();
CREATE DATABASE IF NOT EXISTS nng_dm;
SHOW DATABASES;
"

echo ""
echo "========== 部署完成 =========="
echo "Doris FE 查询端口: 9030"
echo "Doris Web UI: http://${FE_IP}:8030"
echo "下一步："
echo "  1. 把 doris_dm_ddl.sql 和 doris_seed_data.sql 拷到虚拟机"
echo "  2. mysql -uroot -P9030 -h127.0.0.1 < doris_dm_ddl.sql"
echo "  3. mysql -uroot -P9030 -h127.0.0.1 < doris_seed_data.sql"
echo "  4. SmartBI 新建 MySQL 数据源连 ${FE_IP}:9030 / nng_dm"
