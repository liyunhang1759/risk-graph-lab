/*
 * ============================================================
 * AIIP 总线消息交互平台 - 二次封装接口脚本（HTTP 版）
 * 接口：供应链交易图谱 - 4A 倒挂（互售闭环）查询
 * 服务编码：API-SC-001
 * 版本：V1
 *
 * 改动说明（相对原始航班接口脚本）：
 *   1. 第三方接口 url：https -> http，走 AIIP 总线（#{AIIP-host} 平台变量）
 *   2. 数据校验接口 apiCheck：https://172.26.17.225 -> http://172.26.17.225
 *   3. fromCode 由 API-IDC-FO08 改为本项目服务编码 API-SC-001
 *   4. 接口路径由 /IDC/getFoFlightOprStatD/V1 改为 /SC/getSupplyChainInversion/V1
 *   5. 响应字段遵循《信息交互平台接口规范》：code/from/requestId/time/data/errorMsg
 * ============================================================
 */
importClass(com.roma.apic.livedata.client.v1.HttpClient);
importClass(com.roma.apic.livedata.provider.v1.APIConnectResponse);

function execute(data) {
    var event = JSON.parse(data);

    // ---------- 生成当前时间 yyyy-MM-dd HH:mm:ss ----------
    var now = new Date();
    var year = now.getFullYear();
    var month = String(now.getMonth() + 1);
    if (month < 10) { month = '0' + month; }
    var day = String(now.getDate());
    if (day < 10) { day = '0' + day; }
    var hours = String(now.getHours());
    if (hours < 10) { hours = '0' + hours; }
    var minutes = String(now.getMinutes());
    if (minutes < 10) { minutes = '0' + minutes; }
    var seconds = String(now.getSeconds());
    if (seconds < 10) { seconds = '0' + seconds; }
    var time = year + '-' + month + '-' + day + ' ' + hours + ':' + minutes + ':' + seconds;

    // ---------- 调用第三方接口（HTTP，走 AIIP 总线）----------
    // 原：'https://10.31.2.15/NNG/IDC/getFoFlightOprStatD/V1'
    // 改：'#{AIIP-host}' + '/SC/getSupplyChainInversion/V1'  （http 协议）
    var httpClient = new HttpClient();
    var url = '#{AIIP-host}' + '/SC/getSupplyChainInversion/V1';
    var resp = httpClient.request('POST', url, {}, JSON.stringify(event.body), 'application/json');

    // ---------- 响应参数封装 ----------
    var body = resp.body().string();
    var resultJson = JSON.parse(body);
    var errMsg = resultJson.errMsg;
    var errCode = resultJson.errCode;
    var requestId = event.headers.requestid;

    var fromCode = 'API-SC-001';
    var response = {};
    if (errMsg != null) {
        response = { code: errCode, from: fromCode, requestId: requestId, time: time, errorMsg: errMsg };
    } else {
        response.code = '200';
        response.from = fromCode;
        response.requestId = requestId;
        response.time = time;
        Object.assign(response, resultJson.data);
        delete response.columnNames;
    }

    // ---------- 数据校验回传（HTTP）----------
    // 原：'https://172.26.17.225/XIY/ISSEP/apiCheck/V1'
    // 改：'http://172.26.17.225/XIY/ISSEP/apiCheck/V1'
    if (response.data != null) {
        var checkParam = {};
        checkParam.romaurl = event.uri;
        checkParam.data = response.data;
        var checkResp = httpClient.request('POST',
            'http://172.26.17.225/XIY/ISSEP/apiCheck/V1',
            { Host: 'apic-issep.xxia.com' },
            JSON.stringify(checkParam),
            'application/json');
        checkResp.close();
    }

    return JSON.stringify(response);
}
