# 供应链交易图谱接口规范（AIIP 总线 · HTTP）

> 服务编码：`API-SC-001`　版本：V1　协议：**HTTP POST**　字符集：UTF-8
> 本接口遵循《信息交互平台【智能数据中心系统】接口规范 1.0》的报文结构，
> 数据格式借鉴《银行业金融机构监管数据标准化规范（2021版）采集技术接口说明》的缺省值约定。

---

## 一、基本信息

| 项目 | 值 |
|---|---|
| 接口类型 | API |
| 服务编码 | API-SC-001 |
| API 名称 | 供应链交易图谱-4A倒挂(互售闭环)查询-V1 |
| API 路径 | `/SC/getSupplyChainInversion/V1` |
| HTTP 协议 | **http**（原航班接口为 https，本项目按 AIIP 总线要求改为 http） |
| HTTP 方法 | POST |
| 内容类型 | application/json |
| 服务管理者 | 信息交互平台（AIIP） |

---

## 二、请求头（Header）

| 参数名称 | 必填 | 类型 | 长度 | 参数描述 | 数据样例 |
|---|---|---|---|---|---|
| requestId | M | String | 64 | 请求唯一标识 | `SC-20261220220000-5g63s7ag` |

> requestId 命名规则：`{请求方系统缩略语}-{yyyyMMddHHmmss}-{UUID前8位}`

## 三、请求参数（Body）

| 参数名称 | 必选(M)/可选(O) | 类型 | 长度 | 参数描述 | 示例 |
|---|---|---|---|---|---|
| statDate | M | String | 8 | 统计日期，格式 `yyyyMMdd`；空值填 `99991231` | `20261220` |
| pageNum | M | Number | 10 | 分页数 | 1 |
| pageSize | M | Number | 10 | 每页返回行数，最大 500 | 100 |

**请求样例**：
```json
{
  "statDate": "20261220",
  "pageNum": 1,
  "pageSize": 100
}
```

---

## 四、响应参数（HTTP 200）

| 参数名称 | 类型 | 长度 | 参数含义 |
|---|---|---|---|
| code | String | 10 | 执行成功：200 |
| from | String | 50 | 接口服务编码，固定 `API-SC-001` |
| requestId | String | 64 | 请求头传入的唯一标识 |
| time | String | 20 | 当前系统时间，格式 `yyyy-MM-dd HH:mm:ss` |
| totalSize | String | 10 | 总记录数 |
| rowSize | Number | 10 | 返回数据条数 |
| columnSize | Number | 10 | 返回字段数 |
| data | Array | — | 4A 倒挂（互售闭环）明细数组 |

**data 数组元素**：

| 参数名称 | 类型 | 参数含义 | 数据样例 | 缺省值 |
|---|---|---|---|---|
| sellerUnitId | bigint | 卖方仓库单元ID（=psi_warehouse.id） | 8001 | 0 |
| sellerName | string | 卖方主体名称 | 北京国贸自营店 | 空 |
| buyerUnitId | bigint | 买方仓库单元ID | 8002 | 0 |
| buyerName | string | 买方主体名称 | 上海南京路店 | 空 |
| aToB | decimal | A→B 调拨金额 | 50000.00 | 0 |
| bToA | decimal | B→A 调拨金额 | 48000.00 | 0 |
| statDate | string | 统计日期 yyyyMMdd | 20261220 | 99991231 |
| etlTime | string | ETL 时间 yyyy-MM-dd HH:mm:ss | 2026-12-20 22:00:00 | 000000 |

**响应样例**：
```json
{
  "code": "200",
  "from": "API-SC-001",
  "requestId": "SC-20261220220000-5g63s7ag",
  "time": "2026-12-20 22:15:30",
  "totalSize": "2",
  "rowSize": 2,
  "columnSize": 8,
  "data": [
    {
      "sellerUnitId": 8001, "sellerName": "北京国贸自营店",
      "buyerUnitId": 8002, "buyerName": "上海南京路店",
      "aToB": 50000.00, "bToA": 48000.00,
      "statDate": "20261220", "etlTime": "2026-12-20 22:00:00"
    },
    {
      "sellerUnitId": 8003, "sellerName": "深圳华强北店",
      "buyerUnitId": 8004, "buyerName": "广州天河店",
      "aToB": 22000.00, "bToA": 21000.00,
      "statDate": "20261220", "etlTime": "2026-12-20 22:00:00"
    }
  ]
}
```

---

## 五、错误码

| 状态码 | 错误码 | 错误信息 | 处理措施 |
|---|---|---|---|
| 200 | 200 | — | 成功 |
| 400 | 400 | Parameter value does not match the rules | 修改参数与规则匹配 |
| 500 | 500 | System error | 查看系统错误日志 |

---

## 六、数据格式约定（借鉴金融监管规范）

| 类型 | 缺省值 | 说明 |
|---|---|---|
| 日期类型 | `99991231` | 日期型空值 |
| 年月类型 | `999912` | 年月型空值 |
| 时间类型 | `000000` | 时间型空值 |
| 数字类型 | `0` | 数值型空值 |
| 字符类型 | 空字符串 | 字符型空值 |
| 自定义编码 | `0000` | 未知商户/供应商类型编码 |

---

## 七、二次封装脚本改动点（https → http 上 AIIP 总线）

脚本文件：`supplychain-inversion-http.js`

| 序号 | 改动项 | 原值 | 新值 |
|---|---|---|---|
| 1 | 第三方接口协议 | `https://10.31.2.15/...` | `http://#{AIIP-host}/...` |
| 2 | 第三方接口路径 | `/NNG/IDC/getFoFlightOprStatD/V1` | `/SC/getSupplyChainInversion/V1` |
| 3 | 数据校验接口协议 | `https://172.26.17.225/XIY/ISSEP/apiCheck/V1` | `http://172.26.17.225/XIY/ISSEP/apiCheck/V1` |
| 4 | 服务编码 fromCode | `API-IDC-FO08` | `API-SC-001` |
| 5 | 响应封装 | 不变 | 仍遵循 code/from/requestId/time/data/errorMsg |

> 保留的既有逻辑：时间生成（`yyyy-MM-dd HH:mm:ss`）、HttpClient POST 调用、
> 响应封装（成功合并 data / 失败返回 errorMsg）、`delete response.columnNames`、
> 数据校验回传（apiCheck）。
