# -*- coding: utf-8 -*-
"""
BI 指标模拟接口服务（供 SmartBI 通过 HTTP 消费，或本地调试接口格式）
- 优先连 Doris（pymysql），连不上则回退到内置模拟数据
- 接口信封遵循项目规范：code/from/requestId/time/data/errorMsg
- 运行：python bi_mock_api.py   默认监听 0.0.0.0:18080
"""
import json, uuid, datetime, os
from http.server import BaseHTTPRequestHandler, HTTPServer

# 尝试连 Doris
try:
    import pymysql
    DORIS = dict(host="127.0.0.1", port=9030, user="root", password="", database="nng_dm", charset="utf8mb4")
except ImportError:
    pymysql = None
    DORIS = None

# 内置模拟数据（Doris 不可用时的回退）
MOCK = {
    "dm_nbs_asset_utilize_stat_m": [
        {"stat_month": "202612", "building_name": "T1航站楼", "total_area": 12580.50, "rentable_area": 11820.00,
         "vacant_area": 1750.30, "vacant_rate": 14.81, "open_rate": 88.24},
        {"stat_month": "202612", "building_name": "T2航站楼", "total_area": 9800.00, "rentable_area": 9100.00,
         "vacant_area": 820.00, "vacant_rate": 9.01, "open_rate": 92.50},
    ],
    "dm_hrm_exam_pass_rate_stat_m": [
        {"stat_period": "202612", "org_sk": "8f3a2b01", "exam_submit_cnt": 1250, "pass_cnt": 1108,
         "pass_rate": 88.64, "first_pass_rate": 82.30, "pass_rate_best": 91.12},
        {"stat_period": "202611", "org_sk": "8f3a2b02", "exam_submit_cnt": 980, "pass_cnt": 831,
         "pass_rate": 84.80, "first_pass_rate": 79.15, "pass_rate_best": 88.00},
    ],
    "dm_nbs_member_active_stat_m": [
        {"stat_date": "202612", "member_qty": 15230, "active_member_qty": 8920, "order_qty": 45320,
         "pay_amt": 12895600.50, "avg_order_amt": 284.55, "repeat_member_qty": 3210},
    ],
}

API_MAP = {
    "/BI/getAssetUtilize/V1": "dm_nbs_asset_utilize_stat_m",
    "/BI/getExamPassRate/V1": "dm_hrm_exam_pass_rate_stat_m",
    "/BI/getMemberActive/V1": "dm_nbs_member_active_stat_m",
}


def now():
    return datetime.datetime.now().strftime("%Y%m%d%H%M%S")


def envelope(req, code="0000", data=None, msg=""):
    return {
        "code": code,
        "from": "DORIS-BI",
        "requestId": req.get("requestId", str(uuid.uuid4())),
        "time": now(),
        "data": data if data is not None else [],
        "errorMsg": msg,
    }


def query_doris(table, columns="*", where=None, limit=1000):
    if not pymysql:
        return None
    try:
        conn = pymysql.connect(**DORIS)
        with conn.cursor(pymysql.cursors.DictCursor) as cur:
            sql = f"SELECT {columns} FROM {table}"
            if where:
                sql += " WHERE " + " AND ".join(f"{k}='{v}'" for k, v in where.items())
            sql += f" LIMIT {limit}"
            cur.execute(sql)
            rows = cur.fetchall()
            for r in rows:
                for k, v in r.items():
                    if isinstance(v, bytes):
                        r[k] = v.decode("utf-8", errors="replace")
            return rows
    except Exception as e:
        print("Doris 查询失败，回退模拟数据:", e)
        return None
    finally:
        try:
            conn.close()
        except Exception:
            pass


class Handler(BaseHTTPRequestHandler):
    def do_POST(self):
        length = int(self.headers.get("Content-Length", 0))
        body = self.rfile.read(length).decode("utf-8", errors="replace")
        try:
            req = json.loads(body)
        except Exception:
            req = {}
        path = self.path.split("?")[0]

        if path in API_MAP:
            table = API_MAP[path]
            params = req.get("data", {})
            # 优先查 Doris
            rows = query_doris(table, where=params if params else None)
            if rows is None:
                rows = MOCK.get(table, [])
            resp = envelope(req, "0000", rows)
        elif path == "/BI/queryIndicator/V1":
            d = req.get("data", {})
            table = d.get("tableName", "")
            cols = d.get("columns", "*")
            where = d.get("filter", {})
            limit = d.get("limit", 1000)
            rows = query_doris(table, cols, where, limit)
            if rows is None:
                rows = MOCK.get(table, [])
            resp = envelope(req, "0000", rows)
        else:
            resp = envelope(req, "1002", [], "未知服务编码或路径")

        out = json.dumps(resp, ensure_ascii=False).encode("utf-8")
        self.send_response(200)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(out)))
        self.end_headers()
        self.wfile.write(out)

    def log_message(self, fmt, *args):
        print("[%s] %s" % (now(), fmt % args))


if __name__ == "__main__":
    port = 18080
    print("BI 指标模拟接口已启动: http://127.0.0.1:%d" % port)
    print("接口列表:")
    for p in list(API_MAP.keys()) + ["/BI/queryIndicator/V1"]:
        print("  POST", p)
    HTTPServer(("0.0.0.0", port), Handler).serve_forever()
