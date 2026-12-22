# -*- coding: utf-8 -*-
"""基于表结构生成指标清单 Markdown，供需求/接口文档引用。"""
import os, json

OUT = r"D:\risk-graph-lab\docs\bi-lab"
data = json.load(open(os.path.join(OUT, "tables.json"), encoding="utf-8"))
tables, comments = data["tables"], data["comments"]

# 中文表名映射（从脚本名推断）
CN = {
    "dm_bm_sys_dict_data_dtl": "字典数据明细", "dm_bm_sys_user_info_dtl": "用户信息明细",
    "dm_nbs_asset_utilize_day_dtl": "商业资产利用日快照", "dm_nbs_asset_utilize_stat_m": "商业资产利用月汇总",
    "dm_nbs_lease_contract_dtl": "租赁合同明细", "dm_nbs_lease_contract_stat_m": "租赁合同月统计",
    "dm_nbs_lease_income_stat_m": "租赁收入月报", "dm_nbs_member_active_stat_d": "会员活跃日报",
    "dm_nbs_member_active_stat_m": "会员活跃月报", "dm_nbs_member_active_stat_q": "会员活跃季报",
    "dm_nbs_member_active_stat_y": "会员活跃年报", "dm_nbs_open_merchant_stat_d": "开店商户日报",
    "dm_nbs_open_merchant_stat_m": "开店商户月报", "dm_nbs_open_merchant_stat_q": "开店商户季报",
    "dm_nbs_open_merchant_stat_y": "开店商户年报", "dm_nbs_rent_collect_stat_m": "租金收缴月统计",
    "dm_nbs_rent_sale_stat_m": "租售比月报", "dm_nbs_rent_sale_stat_q": "租售比季报",
    "dm_nbs_rent_sale_stat_y": "租售比年报", "dm_nbs_store_biz_day_dtl": "店铺经营日明细",
    "dm_nbs_store_biz_stat_m": "店铺经营月统计", "dm_nbs_tax_entity_period_stat_m": "纳税主体期间统计",
    "dm_hrm_emergency_cover_stat_m": "应急预案培训覆盖率月表", "dm_hrm_emergency_exam_stat_m": "应急预案考试月表",
    "dm_hrm_emergency_session_stat_d": "应急培训场次日报", "dm_hrm_emergency_session_stat_m": "应急培训场次月报",
    "dm_hrm_emergency_session_stat_y": "应急培训场次年报", "dm_hrm_emp_org_snapshot_stat_m": "人员组织快照月表",
    "dm_hrm_exam_pass_rate_stat_m": "考试通过率月表", "dm_hrm_exam_pass_rate_stat_q": "考试通过率季表",
    "dm_hrm_exam_pass_rate_stat_y": "考试通过率年表", "dm_hrm_exam_record_detail_dtl": "考试记录明细",
    "dm_hrm_passport_pass_stat_m": "持证上岗通过率月表", "dm_hrm_passport_pass_stat_q": "持证上岗通过率季表",
    "dm_hrm_passport_pass_stat_y": "持证上岗通过率年表", "dm_hrm_qual_passport_status_dtl": "资质证书状态明细",
    "dm_hrm_trn_plan_progress_stat_m": "培训计划进度月表", "dm_hrm_trn_plan_progress_stat_q": "培训计划进度季表",
    "dm_hrm_trn_plan_progress_stat_y": "培训计划进度年表", "dm_hrm_trn_task_exec_detail_dtl": "培训任务执行明细",
    "dm_tt_study_stat_task_dtl": "培训任务学习记录", "dm_tt_train_plan_dtl": "培训计划明细",
    "dm_tt_train_task_dtl": "培训任务明细",
}

biz = [t for t in tables if "nbs" in t["table"] or "bm_" in t["table"]]
mgmt = [t for t in tables if t not in biz]

def render_section(title, items):
    out = [f"### {title}\n", "| 表名 | 中文名 | 字段数 | 关键指标字段 |", "|---|---|---|---|"]
    for t in items:
        n = t["table"]
        cn = CN.get(n, n)
        key_cols = [c for c in t["columns"] if any(x in c for x in ("_rate", "_amt", "_qty", "_cnt", "_num", "_area"))]
        key = ", ".join(key_cols[:4]) if key_cols else "-"
        out.append(f"| `{n}` | {cn} | {len(t['columns'])} | {key} |")
    return "\n".join(out)

md = ["# 集市层指标表清单（自动提取）\n",
      "来源：Hive→Doris 迁移任务配置（43 个 job）+ 各层 ETL 脚本。\n",
      "## 商业域（22 张）\n", render_section("商业域指标表", biz),
      "\n## 管理域（21 张）\n", render_section("管理域指标表", mgmt)]

path = os.path.join(OUT, "指标表清单.md")
with open(path, "w", encoding="utf-8") as f:
    f.write("\n".join(md))
print("已生成:", path)
