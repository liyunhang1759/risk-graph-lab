# -*- coding: utf-8 -*-
"""为每张 DM 表生成 INSERT 种子数据（每张表 3 行模拟数据）。"""
import os, json, random

OUT = r"D:\risk-graph-lab\docs\bi-lab"
data = json.load(open(os.path.join(OUT, "tables.json"), encoding="utf-8"))
tables = data["tables"]
random.seed(20261221)


def sample_value(col, typ):
    c = col.lower()
    if typ == "DATETIME":
        return "'2026-12-21 10:30:00'"
    if typ == "DATE":
        return "'2026-12-21'"
    if typ == "BIGINT":
        return str(random.randint(0, 5000))
    if typ == "DECIMAL(18,2)":
        return str(round(random.uniform(0, 50000), 2))
    # 字符串
    if c.endswith("_name"):
        return f"'{random.choice(['T1航站楼','T2航站楼','商业街A区','商业街B区'])}'"
    if c.endswith("_code") or c == "airport_company_code":
        return "'NNG'"
    if c.endswith("_id") or c.endswith("_sk"):
        return f"'{random.choice(['M001','M002','M003','B001','B002'])}'"
    if c.endswith("_time"):
        return "'2026-12-21 10:30:00'"
    if c in ("p_date",):
        return "'20261231'"
    if "month" in c or "period" in c:
        return "'202612'"
    return f"'{random.choice(['正常','是','NNG','1','2'])}'"


def infer_type(col):
    c = col.lower()
    if c.endswith("_time") or c == "etl_time":
        return "DATETIME"
    if c == "p_date" or c.endswith("_date"):
        return "DATE"
    if c.endswith("_rate") or c.endswith("_amt") or c.endswith("_amount") or c.endswith("_area"):
        return "DECIMAL(18,2)"
    if c.endswith("_cnt") or c.endswith("_qty") or c.endswith("_num") or c.startswith("is_"):
        return "BIGINT"
    return "VARCHAR"


lines = ["-- 集市层模拟种子数据（每表 3 行，供 SmartBI 报表展示）", "USE `nng_dm`;", ""]
for t in tables:
    table = t["table"]
    cols = t["columns"]
    lines.append(f"-- {table}")
    for i in range(3):
        vals = [sample_value(c, infer_type(c)) for c in cols]
        lines.append(f"INSERT INTO `{table}` VALUES ({', '.join(vals)});")
    lines.append("")

path = os.path.join(OUT, "doris_seed_data.sql")
with open(path, "w", encoding="utf-8") as f:
    f.write("\n".join(lines))
print("已生成:", path)
print(f"共 {len(tables)} 张表 x 3 行 = {len(tables)*3} 条 INSERT")
