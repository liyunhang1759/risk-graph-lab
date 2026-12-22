# -*- coding: utf-8 -*-
"""查看典型脚本完整内容与 JSON 任务定义，用于反推表结构。"""
import os, json, re

OUT = r"D:\risk-graph-lab\docs\bi-lab"
scripts = json.load(open(os.path.join(OUT, "all_scripts.json"), encoding="utf-8"))

# 1) 看 2 个 DM 集市层脚本完整内容
print("########## DM 商业域脚本样例 ##########")
for s in scripts:
    if "dm_nbs_asset_utilize_day_dtl" in s["name"] and "20261214" in s["pkg"]:
        print("FILE:", s["name"])
        print(s["text"][:6000])
        break

print("\n\n########## DM 管理域脚本样例 ##########")
for s in scripts:
    if "dm_hrm_exam_pass_rate_stat_m" in s["name"] and "20261214" in s["pkg"]:
        print("FILE:", s["name"])
        print(s["text"][:6000])
        break

# 2) 看 DWR 宽表脚本样例
print("\n\n########## DWR 宽表脚本样例 ##########")
for s in scripts:
    if "dwr_nbs_member_trade_wide" in s["name"]:
        print("FILE:", s["name"])
        print(s["text"][:5000])
        break

# 3) JSON 任务定义结构
print("\n\n########## JSON 任务定义 ##########")
cfg = json.load(open(r"D:\RPSA-Nngjjc-RWSJ-Ⅳ-main\input\_bak\作业包导出\20261214\cdm_dm集市层hive迁移dws任务配置.json", encoding="utf-8"))
jobs = cfg["jobs"]
print("任务数:", len(jobs))
print("首任务字段:", list(jobs[0].keys()))
print(json.dumps(jobs[0], ensure_ascii=False, indent=1)[:3000])
