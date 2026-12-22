-- ============================================================
-- 风控交易图谱 - MySQL 建表与模拟数据
-- 数据库: risk_graph
-- 模型: 账户(点) + 交易(边) + 设备(点) + 登录(边)
-- ============================================================
CREATE DATABASE IF NOT EXISTS risk_graph DEFAULT CHARACTER SET utf8mb4;
USE risk_graph;

-- 1. 账户表（点）
CREATE TABLE IF NOT EXISTS account (
    account_id   BIGINT PRIMARY KEY,
    name         VARCHAR(64),
    id_card      VARCHAR(32),
    phone        VARCHAR(20),
    city         VARCHAR(32),
    register_date DATE,
    risk_level   INT DEFAULT 0 COMMENT '0正常 1关注 2高危'
);

-- 2. 设备表（点）
CREATE TABLE IF NOT EXISTS device (
    device_id   VARCHAR(64) PRIMARY KEY,
    device_type VARCHAR(32),
    ip          VARCHAR(32)
);

-- 3. 交易表（边：账户 -> 账户）
CREATE TABLE IF NOT EXISTS transaction_log (
    tx_id        BIGINT PRIMARY KEY,
    src_account  BIGINT NOT NULL,
    dst_account  BIGINT NOT NULL,
    amount       DECIMAL(18,2),
    tx_time      DATETIME,
    channel      VARCHAR(32),
    is_fraud     TINYINT DEFAULT 0,
    INDEX idx_src (src_account),
    INDEX idx_dst (dst_account)
);

-- 4. 登录表（边：账户 -> 设备）
CREATE TABLE IF NOT EXISTS login_log (
    login_id    BIGINT PRIMARY KEY,
    account_id  BIGINT NOT NULL,
    device_id   VARCHAR(64) NOT NULL,
    login_time  DATETIME,
    location    VARCHAR(64)
);

-- ==================== 模拟数据 ====================
INSERT INTO account VALUES
(1001,'张三','110101199001011234','13800001001','北京','2024-01-10',0),
(1002,'李四','110101199203054321','13800001002','上海','2024-02-15',0),
(1003,'王五','310101198806072345','13800001003','上海','2024-03-20',1),
(1004,'赵六','440301199511089876','13800001004','深圳','2024-04-05',2),
(1005,'孙七','440301199702136543','13800001005','深圳','2024-05-12',0),
(1006,'周八','110101198412254567','13800001006','北京','2024-06-18',1);

INSERT INTO device VALUES
('D-001','iPhone','192.168.1.11'),
('D-002','Android','192.168.1.12'),
('D-003','PC','10.0.0.8'),
('D-004','iPhone','172.16.0.9');

INSERT INTO transaction_log VALUES
(5001,1001,1002, 5000.00,'2026-12-01 10:00:00','APP',0),
(5002,1002,1003,12000.00,'2026-12-02 11:30:00','APP',0),
(5003,1003,1004,98000.00,'2026-12-03 14:15:00','WEB',1),
(5004,1004,1005,95000.00,'2026-12-03 14:20:00','WEB',1),
(5005,1001,1004,15000.00,'2026-12-04 09:45:00','APP',0),
(5006,1005,1006, 8000.00,'2026-12-05 16:00:00','APP',0),
(5007,1006,1001, 3000.00,'2026-12-06 08:20:00','APP',0);

INSERT INTO login_log VALUES
(7001,1001,'D-001','2026-12-01 09:55:00','北京'),
(7002,1002,'D-002','2026-12-02 11:25:00','上海'),
(7003,1003,'D-003','2026-12-03 14:10:00','上海'),
(7004,1004,'D-003','2026-12-03 14:18:00','深圳'),  -- 与王五共用设备，可疑
(7005,1005,'D-004','2026-12-05 15:58:00','深圳'),
(7006,1006,'D-004','2026-12-06 08:15:00','北京');  -- 与孙七共用设备，可疑
