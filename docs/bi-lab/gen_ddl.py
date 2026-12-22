# -*- coding: utf-8 -*-
"""根据提取的表结构生成 Doris DDL（智能推断字段类型 + 注释）。"""
import os, json, re

OUT = r"D:\risk-graph-lab\docs\bi-lab"
data = json.load(open(os.path.join(OUT, "tables.json"), encoding="utf-8"))
tables = data["tables"]
comments = data["comments"]

# 字段类型推断规则（按优先级）
def infer_type(col, cmt=""):
    c = col.lower()
    # 主键/代理键/编码类 -> 字符串
    if (c.endswith("_sk") or c.endswith("_id") or c.endswith("_code") or
        c.endswith("_no") or c.endswith("_key") or c in ("airport_company_code",)):
        return "VARCHAR(64)"
    # 时间类
    if c in ("etl_time",) or c.endswith("_time") and not c.endswith("_times"):
        return "DATETIME"
    # p_date 分区字段按 Hive 字符串语义存 yyyyMMdd
    if c == "p_date":
        return "VARCHAR(8)"
    if c in ("stat_date", "settlement_date", "train_date", "birth_dt", "work_start_dt"):
        return "DATE"
    if c in ("create_time", "update_time"):
        return "DATETIME"
    if c.endswith("_date") or c.endswith("_day"):
        return "DATE"
    # 年月/季度/年 统计键
    if c in ("month_sk",) or c.endswith("_month") or c.endswith("_period") or c.endswith("_year"):
        return "VARCHAR(10)"
    if c.endswith("_q") or c.endswith("_code") or "quarter" in c or c.endswith("_sk"):
        return "VARCHAR(16)"
    # 比率/金额/面积/时长 -> DECIMAL
    if (c.endswith("_rate") or c.endswith("_amt") or c.endswith("_amount") or
        c.endswith("_area") or c.endswith("_hours") or c.endswith("_qty") and "amt" in cmt or
        "金额" in cmt or "率" in cmt or "面积" in cmt):
        return "DECIMAL(18,2)"
    # 数量/计数
    if (c.endswith("_cnt") or c.endswith("_qty") or c.endswith("_num") or
        c.startswith("is_") or c.endswith("_count") or "数量" in cmt or "人次" in cmt):
        return "BIGINT"
    # 名称/描述/状态/类型/路径
    if (c.endswith("_name") or c.endswith("_label") or c.endswith("_value") or
        c.endswith("_status") or c.endswith("_type") or c.endswith("_path") or
        c.endswith("_teacher") or c.endswith("_org") or c.endswith("_duty") or
        c in ("duty", "post_level", "identity", "tax_entity", "org")):
        return "VARCHAR(128)"
    return "VARCHAR(64)"

# 生成 DDL
lines = []
lines.append("-- ============================================================")
lines.append("-- 南宁机场 RPSA 项目 · 集市层(DM)指标表 Doris DDL")
lines.append("-- 来源: cdm_dm集市层hive迁移dws任务配置.json + job包ETL脚本")
lines.append("-- 生成时间: 2026-12-21")
lines.append("-- 说明: 字段类型根据字段名与脚本注释智能推断，部署时可按实际调整")
lines.append("-- ============================================================")
lines.append("")
lines.append("CREATE DATABASE IF NOT EXISTS `nng_dm`;")
lines.append("USE `nng_dm`;")
lines.append("")

for t in tables:
    table = t["table"]
    cols = t["columns"]
    # 分区字段
    part_col = "p_date" if "p_date" in cols else None
    body = []
    body.append(f"-- 目标表: dm.{table}  (迁移自 Hive 同表)")
    body.append(f"DROP TABLE IF EXISTS `nng_dm`.`{table}`;")
    body.append(f"CREATE TABLE `nng_dm`.`{table}` (")
    col_defs = []
    for c in cols:
        cmt = comments.get(c.lower(), "")
        typ = infer_type(c, cmt)
        col_def = f"    `{c}` {typ}"
        if cmt:
            col_def += f" COMMENT '{cmt}'"
        col_defs.append(col_def)
    body.append(",\n".join(col_defs))
    body.append(")")
    body.append("COMMENT '集市层指标表 " + table + "'")
    # 用前3个字段做 DUPLICATE KEY（明细模型），避免与分区字段重复
    key_cols = [c for c in cols[:3]]
    body.append("DUPLICATE KEY(" + ", ".join(f"`{c}`" for c in key_cols) + ")")
    # 学习环境用单桶单副本，去掉 range 分区避免空分区报错
    body.append("DISTRIBUTED BY HASH(" + f"`{cols[0]}`" + ") BUCKETS 1")
    body.append('PROPERTIES (')
    body.append('    "replication_num" = "1"')
    body.append(");")
    lines.append("\n".join(body))
    lines.append("")

ddl = "\n".join(lines)
path = os.path.join(OUT, "doris_dm_ddl.sql")
with open(path, "w", encoding="utf-8") as f:
    f.write(ddl)
print(f"已生成: {path}")
print(f"共 {len(tables)} 张表 DDL, {len(ddl)} 字符")
