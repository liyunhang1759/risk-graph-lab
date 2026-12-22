# -*- coding: utf-8 -*-
"""从 JSON 迁移配置提取目标表结构；从脚本提取字段中文注释；合并生成表结构清单。"""
import os, json, re

OUT = r"D:\risk-graph-lab\docs\bi-lab"
CFG = r"D:\RPSA-Nngjjc-RWSJ-Ⅳ-main\input\_bak\作业包导出\20261214\cdm_dm集市层hive迁移dws任务配置.json"

cfg = json.load(open(CFG, encoding="utf-8"))


def get_inputs(configs, prefix):
    res = {}
    for block in configs.get("configs", []):
        for inp in block.get("inputs", []):
            name = inp.get("name", "")
            if name.startswith(prefix):
                res[name] = inp.get("value")
    return res


tables = []
for job in cfg["jobs"]:
    to = get_inputs(job.get("to-config-values", {}), "toJobConfig.")
    frm = get_inputs(job.get("from-config-values", {}), "fromJobConfig.")
    schema = to.get("toJobConfig.schemaName", "")
    table = to.get("toJobConfig.tableName", "")
    cols = to.get("toJobConfig.columnList", "")
    col_list = [c for c in cols.split("&") if c] if isinstance(cols, str) else []
    src_db = frm.get("fromJobConfig.database", "")
    src_table = frm.get("fromJobConfig.table", "")
    tables.append({
        "schema": schema,
        "table": table,
        "columns": col_list,
        "src_db": src_db,
        "src_table": src_table,
        "job_name": job.get("name", ""),
    })

print("=== 迁移任务目标表清单 ===")
for t in tables:
    print(f"[{t['schema']}] {t['table']}  ({len(t['columns'])} 字段)  <- {t['src_db']}.{t['src_table']}")

print(f"\n共 {len(tables)} 张表")

# 从脚本建立 字段->中文注释 映射
scripts = json.load(open(os.path.join(OUT, "all_scripts.json"), encoding="utf-8"))
comments = {}


def clean_cmt(c):
    """清理注释：去掉 SQL 片段、超长文本，只保留简短中文说明。"""
    c = c.strip()
    # 截断到第一个 SQL 关键字或反引号之前
    for marker in ("`", "FROM", "WHERE", "CASE", "SELECT", "JOIN", "sum(", "count(", "round("):
        idx = c.find(marker)
        if idx > 0:
            c = c[:idx]
    c = c.strip().rstrip(",;：:")
    # 只保留含中文或长度合理的短注释
    if len(c) > 40:
        c = c[:40]
    if not c:
        return ""
    return c


for s in scripts:
    text = s["text"]
    # all_scripts 里的 text 是 script 文件的原始 JSON 字符串，content 字段中 \n 是转义的
    # 先把转义的 \n 还原成真实换行
    text = text.replace("\\n", "\n")
    for line in text.split("\n"):
        # 匹配: xxx AS `alias`,  -- 注释  或  xxx AS `alias` -- 注释
        m = re.search(r"AS\s+`(\w+)`\s*,?\s*--\s*(.+)$", line)
        if m:
            alias, cmt = m.group(1), clean_cmt(m.group(2))
            if cmt and alias.lower() not in comments:
                comments[alias.lower()] = cmt

# 保存
with open(os.path.join(OUT, "tables.json"), "w", encoding="utf-8") as f:
    json.dump({"tables": tables, "comments": comments}, f, ensure_ascii=False, indent=1)
print("\n已保存 tables.json")
print("\n=== 字段注释样例 ===")
for k in list(comments.keys())[:25]:
    print(f"  {k}: {comments[k]}")
