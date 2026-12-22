-- ============================================================
-- 风控交易图谱 - Oracle 建表脚本（等价结构）
-- 用户名/表空间按实际环境调整
-- ============================================================
CREATE TABLE account (
    account_id   NUMBER PRIMARY KEY,
    name         VARCHAR2(64),
    id_card      VARCHAR2(32),
    phone        VARCHAR2(20),
    city         VARCHAR2(32),
    register_date DATE,
    risk_level   NUMBER DEFAULT 0
);

CREATE TABLE device (
    device_id   VARCHAR2(64) PRIMARY KEY,
    device_type VARCHAR2(32),
    ip          VARCHAR2(32)
);

CREATE TABLE transaction_log (
    tx_id        NUMBER PRIMARY KEY,
    src_account  NUMBER NOT NULL,
    dst_account  NUMBER NOT NULL,
    amount       NUMBER(18,2),
    tx_time      DATE,
    channel      VARCHAR2(32),
    is_fraud     NUMBER DEFAULT 0
);
CREATE INDEX idx_src ON transaction_log(src_account);
CREATE INDEX idx_dst ON transaction_log(dst_account);

CREATE TABLE login_log (
    login_id    NUMBER PRIMARY KEY,
    account_id  NUMBER NOT NULL,
    device_id   VARCHAR2(64) NOT NULL,
    login_time  DATE,
    location    VARCHAR2(64)
);

-- 用 INSERT ALL 批量插入模拟数据（日期用 TO_DATE）
INSERT ALL
INTO account VALUES (1001,'张三','110101199001011234','13800001001','北京',DATE '2024-01-10',0)
INTO account VALUES (1002,'李四','110101199203054321','13800001002','上海',DATE '2024-02-15',0)
INTO account VALUES (1003,'王五','310101198806072345','13800001003','上海',DATE '2024-03-20',1)
INTO account VALUES (1004,'赵六','440301199511089876','13800001004','深圳',DATE '2024-04-05',2)
INTO account VALUES (1005,'孙七','440301199702136543','13800001005','深圳',DATE '2024-05-12',0)
INTO account VALUES (1006,'周八','110101198412254567','13800001006','北京',DATE '2024-06-18',1)
SELECT 1 FROM dual;

COMMIT;
