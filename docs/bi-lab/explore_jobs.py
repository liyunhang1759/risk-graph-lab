# -*- coding: utf-8 -*-
"""探查作业包：修复中文文件名编码，提取 ETL 脚本内容，统计表名与字段。"""
import os, sys, zipfile, json, re

BASE = r"D:\RPSA-Nngjjc-RWSJ-Ⅳ-main\input\_bak\作业包导出"
OUT = r"D:\risk-graph-lab\docs\bi-lab"
os.makedirs(OUT, exist_ok=True)


def fix_name(name):
    """zipfile 用 cp437 解码的中文名，转回 gbk/utf8。"""
    try:
        return name.encode("cp437").decode("gbk")
    except Exception:
        try:
            return name.encode("cp437").decode("utf-8")
        except Exception:
            return name


def read_zip(zpath):
    """返回 [(修复后的文件名, 文件内容str)]。"""
    result = []
    with zipfile.ZipFile(zpath) as z:
        for info in z.infolist():
            if info.is_dir():
                continue
            name = fix_name(info.filename)
            try:
                raw = z.read(info)
            except Exception:
                continue
            txt = None
            for enc in ("utf-8", "gbk", "gb18030"):
                try:
                    txt = raw.decode(enc)
                    break
                except Exception:
                    continue
            if txt is None:
                txt = raw.decode("utf-8", errors="replace")
            result.append((name, txt))
    return result


# 1) 分析 JSON 配置结构
json_path = os.path.join(BASE, "20261214", "cdm_dm集市层hive迁移dws任务配置.json")
with open(json_path, "r", encoding="utf-8") as f:
    cfg = json.load(f)
print("=== JSON 顶层类型 ===", type(cfg).__name__)
if isinstance(cfg, dict):
    print("=== JSON 顶层 key ===", list(cfg.keys())[:30])
    for k, v in cfg.items():
        print(f"  {k}: {type(v).__name__}, len={len(v) if hasattr(v,'__len__') else '-'}")
elif isinstance(cfg, list):
    print("=== JSON 数组长度 ===", len(cfg))
    if cfg:
        print("=== 首元素 key ===", list(cfg[0].keys()) if isinstance(cfg[0], dict) else type(cfg[0]).__name__)
        print(json.dumps(cfg[0], ensure_ascii=False)[:1500])

# 2) 遍历所有 zip，统计脚本与 SQL 表名
zips = []
for d in ("20261214", "20261209"):
    for fn in os.listdir(os.path.join(BASE, d)):
        if fn.lower().endswith(".zip"):
            zips.append(os.path.join(BASE, d, fn))

all_scripts = []
for zp in zips:
    files = read_zip(zp)
    pkg = os.path.basename(zp).replace(".zip", "")
    scripts = [(n, t) for n, t in files if n.lower().endswith((".script", ".sql"))]
    print(f"\n=== 包 {pkg}: 共 {len(files)} 文件, {len(scripts)} 脚本 ===")
    for n, t in scripts[:5]:
        print("   ", n)
    for n, t in scripts:
        all_scripts.append((pkg, n, t))

print(f"\n=== 脚本总数 {len(all_scripts)} ===")

# 提取所有建表/插入的表名
creates = set()
inserts = set()
for pkg, name, txt in all_scripts:
    for m in re.finditer(r"CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?([\w.]+)", txt, re.I):
        creates.add(m.group(1).lower())
    for m in re.finditer(r"INSERT\s+(?:OVERWRITE\s+)?(?:INTO|TABLE)\s+([\w.]+)", txt, re.I):
        inserts.add(m.group(1).lower())

print(f"\n=== CREATE TABLE 表名 ({len(creates)}) ===")
for t in sorted(creates):
    print("  ", t)
print(f"\n=== INSERT 目标表名 ({len(inserts)}) ===")
for t in sorted(inserts):
    print("  ", t)

# 保存完整脚本供后续分析
with open(os.path.join(OUT, "all_scripts.json"), "w", encoding="utf-8") as f:
    json.dump([{"pkg": p, "name": n, "text": t} for p, n, t in all_scripts], f, ensure_ascii=False, indent=1)
print("\n已保存 all_scripts.json")
