-- ============================================================
-- 供应链交易图谱 - 基于商业域 POS 系统 PSI 供销存真实表结构
-- 来源：POS表采集与4A倒挂分析_20261218.xlsx（数据资产/数仓 Mapping 设计文档）
-- 表名、字段名均保留原系统命名，未改写
--
-- 数据格式约定（借鉴《银行业金融机构监管数据标准化规范2021采集技术接口说明》）：
--   日期类型空值   -> 99991231
--   年月类型空值   -> 999912
--   时间类型空值   -> 000000
--   数字类型空值   -> 0
--   字符类型空值   -> ''
--   编码默认值     -> 0000（本项目自定义：未知商户/供应商类型编码）
-- ============================================================
CREATE DATABASE IF NOT EXISTS supply_chain DEFAULT CHARACTER SET utf8mb4;
USE supply_chain;

-- 1. 供应商主档（来源：psi_supplier 供应商表）
CREATE TABLE IF NOT EXISTS psi_supplier (
    id            BIGINT PRIMARY KEY COMMENT '主键ID',
    supplier_code VARCHAR(32)  COMMENT '供应商编码',
    supplier_name VARCHAR(128) COMMENT '供应商名称',
    contact_name  VARCHAR(64)  COMMENT '联系人姓名',
    contact_phone VARCHAR(32)  COMMENT '联系电话',
    address       VARCHAR(256) COMMENT '地址',
    supplier_type VARCHAR(4)   DEFAULT '0000' COMMENT '供应商类型编码，未知=0000',
    sort_order    INT          DEFAULT 0,
    status        INT          DEFAULT 1 COMMENT '1正常 0停用',
    remark        VARCHAR(256) COMMENT '备注'
) COMMENT='供应商表';

-- 2. 商户/购买方主档（来源：psi_merchant_ext，merchant_id -> tenant.id）
CREATE TABLE IF NOT EXISTS psi_merchant (
    id            BIGINT PRIMARY KEY COMMENT '主键ID = tenant.id',
    merchant_code VARCHAR(32)  COMMENT '商户编码',
    merchant_name VARCHAR(128) COMMENT '商户名称',
    merchant_type VARCHAR(4)   DEFAULT '0000' COMMENT '商户类型编码，未知=0000',
    warehouse_type VARCHAR(4)  DEFAULT '0000' COMMENT '仓库类型编码',
    status        INT          DEFAULT 1,
    remark        VARCHAR(256)
) COMMENT='PSI商户扩展属性表(购买方)';

-- 3. 商品-供应商关联表（来源：psi_product_supplier_rel）
CREATE TABLE IF NOT EXISTS psi_product_supplier_rel (
    id           BIGINT PRIMARY KEY,
    product_id   BIGINT        COMMENT '商品ID',
    supplier_id  BIGINT        COMMENT '供应商ID',
    supply_price DECIMAL(18,2) COMMENT '供货价',
    is_default   INT DEFAULT 0 COMMENT '是否默认供应商 1是 0否'
) COMMENT='商品-供应商关联表';

-- 4. 采购单头表（购买方 merchant_id -> 供应商 supplier_id，核心边表）
CREATE TABLE IF NOT EXISTS psi_purchase_order (
    id               BIGINT PRIMARY KEY,
    order_code       VARCHAR(64)  COMMENT '采购单号',
    initiator_type   INT          COMMENT '发起方 1-商户发起 2-仓库发起',
    merchant_id      BIGINT       COMMENT '商户ID(购买方) -> tenant.id',
    warehouse_id     BIGINT       COMMENT '发起仓库ID -> psi_warehouse.id',
    supplier_id      BIGINT       COMMENT '供应商ID -> psi_supplier.id',
    store_id         BIGINT       COMMENT '门店ID',
    order_date       DATE         COMMENT '采购日期，空=99991231',
    total_amount     DECIMAL(18,2) COMMENT '总金额',
    total_quantity   INT          COMMENT '总数量',
    order_status     INT          COMMENT '单据状态',
    audit_status     INT          COMMENT '审核状态',
    etl_time         VARCHAR(24)  COMMENT 'ETL时间',
    INDEX idx_buyer (merchant_id),
    INDEX idx_supplier (supplier_id)
) COMMENT='采购单头表';

-- 5. 调拨单头表（供应商互售：from_unit_id -> to_unit_id）
CREATE TABLE IF NOT EXISTS psi_transfer_order (
    id             BIGINT PRIMARY KEY,
    transfer_code  VARCHAR(64) COMMENT '调拨单号',
    from_unit_id   BIGINT      COMMENT '调出仓库单元ID(卖方)',
    to_unit_id     BIGINT      COMMENT '调入仓库单元ID(买方)',
    store_id       BIGINT,
    transfer_date  DATE        COMMENT '调拨日期，空=99991231',
    total_amount   DECIMAL(18,2),
    transfer_status INT,
    INDEX idx_from (from_unit_id),
    INDEX idx_to (to_unit_id)
) COMMENT='调拨单头表(供应商互售)';

-- 6. 仓库与自营商户多对多关系表（key 归一化桥表：warehouse_unit -> merchant）
CREATE TABLE IF NOT EXISTS psi_warehouse_merchant_rel (
    id          BIGINT PRIMARY KEY,
    warehouse_id BIGINT COMMENT '仓库ID -> psi_warehouse.id',
    merchant_id  BIGINT COMMENT '商户ID -> tenant.id',
    store_id     BIGINT COMMENT '租铺ID -> lease_unit.id',
    INDEX idx_wh (warehouse_id),
    INDEX idx_mer (merchant_id)
) COMMENT='仓库与自营商户多对多关系表';

-- 7. 出库单头表（仓库 -> 目标商户）
CREATE TABLE IF NOT EXISTS psi_outbound_order (
    id               BIGINT PRIMARY KEY,
    outbound_code    VARCHAR(64) COMMENT '出库单号',
    warehouse_unit_id BIGINT     COMMENT '仓库单元ID(发货方)',
    store_id         BIGINT,
    target_merchant_id BIGINT    COMMENT '目标商户ID(出库目标自营商户)',
    outbound_date    DATE        COMMENT '出库日期，空=99991231',
    total_amount     DECIMAL(18,2),
    INDEX idx_wh_unit (warehouse_unit_id),
    INDEX idx_target (target_merchant_id)
) COMMENT='出库单头表';

-- ==================== 模拟数据（体现购买方-供应商-互售关系）====================

-- 供应商（S 系列，id 用 9 开头与商户区分）
INSERT INTO psi_supplier VALUES
(9001,'SUP-CZ01','长虹电器供应商','陈经理','13900009001','深圳市南山区科技园','0000',1,1,'家电类供应商'),
(9002,'SUP-HW02','华为终端供应商','李经理','13900009002','深圳市龙岗区坂田','0000',2,1,'3C类供应商'),
(9003,'SUP-MD03','美的日用供应商','王经理','13900009003','佛山市顺德区','0000',3,1,'日用品供应商'),
(9004,'SUP-LG04','海尔智家供应商','赵经理','13900009004','青岛市崂山区','0000',4,1,'家电类供应商');

-- 商户/购买方（M 系列，id = tenant.id）
INSERT INTO psi_merchant VALUES
(1001,'MER-BJ01','北京国贸自营店','0000','0000',1,'华北区'),
(1002,'MER-SH02','上海南京路店','0000','0000',1,'华东区'),
(1003,'MER-SZ03','深圳华强北店','0000','0000',1,'华南区'),
(1004,'MER-GZ04','广州天河店','0000','0000',1,'华南区');

-- 商品-供应商关系（一个商品可多供应商供货）
INSERT INTO psi_product_supplier_rel VALUES
(1,500101,9001,1500.00,1),
(2,500101,9004,1480.00,0),
(3,500102,9002,3200.00,1),
(4,500103,9003,260.00,1),
(5,500103,9001,255.00,0);

-- 采购单：购买方 -> 供应商（核心边）
INSERT INTO psi_purchase_order VALUES
(7001,'PO-20261201-001',1,1001,8001,9001,0,'2026-12-01',150000.00,100,3,2,'2026-12-01 02:00:00'),
(7002,'PO-20261202-002',2,1002,8002,9002,0,'2026-12-02',320000.00,100,3,2,'2026-12-02 02:00:00'),
(7003,'PO-20261203-003',1,1003,8003,9001,0,'2026-12-03', 96000.00, 64,3,2,'2026-12-03 02:00:00'),
(7004,'PO-20261204-004',1,1004,8004,9003,0,'2026-12-04', 26000.00,100,3,2,'2026-12-04 02:00:00'),
(7005,'PO-20261205-005',2,1001,8001,9004,0,'2026-12-05',148000.00,100,3,2,'2026-12-05 02:00:00'),
(7006,'PO-20261206-006',1,1002,8002,9003,0,'2026-12-06', 13000.00, 50,3,2,'2026-12-06 02:00:00'),
-- 日期空值示例：0006 单日期用 99991231（借鉴金融规范）
(7007,'PO-20261207-007',1,1003,8003,9002,0,'9999-12-31',     0.00,  0,0,0,'2026-12-07 02:00:00');

-- 调拨单：供应商互售（from_unit 卖方 -> to_unit 买方）
-- 单元 8001~8004 通过桥表映射到商户；互售形成 A<->B 双向边（4A倒挂分析对象）
INSERT INTO psi_transfer_order VALUES
(6001,'TF-20261210-001',8001,8002,0,'2026-12-10',50000.00,3),
(6002,'TF-20261211-002',8002,8001,0,'2026-12-11',48000.00,3),  -- 与6001构成互售(倒挂)
(6003,'TF-20261212-003',8003,8004,0,'2026-12-12',22000.00,3),
(6004,'TF-20261213-004',8004,8003,0,'2026-12-13',21000.00,3),  -- 与6003构成互售(倒挂)
(6005,'TF-20261214-005',8001,8004,0,'2026-12-14',15000.00,3);

-- 仓库-商户桥表（key 归一化：warehouse_unit 800x -> merchant 100x）
INSERT INTO psi_warehouse_merchant_rel VALUES
(1,8001,1001,0),
(2,8002,1002,0),
(3,8003,1003,0),
(4,8004,1004,0);

-- 出库单：仓库 -> 目标商户
INSERT INTO psi_outbound_order VALUES
(4001,'OUT-20261215-001',8001,0,1002,'2026-12-15',50000.00),
(4002,'OUT-20261216-002',8003,0,1004,'2026-12-16',22000.00),
(4003,'OUT-20261217-003',8002,0,1001,'2026-12-17',48000.00);

-- ==================== 验证查询 ====================
-- 购买方->供应商采购关系
-- SELECT m.merchant_name, s.supplier_name, SUM(p.total_amount) amt, COUNT(*) cnt
-- FROM psi_purchase_order p
-- JOIN psi_merchant m ON p.merchant_id=m.id
-- JOIN psi_supplier s ON p.supplier_id=s.id
-- GROUP BY m.id, s.id ORDER BY amt DESC;

-- 4A倒挂：互为买卖方的供应商对（A->B 且 B->A）
-- SELECT a.merchant_name AS 卖方, b.merchant_name AS 买方, SUM(t.total_amount) amt
-- FROM psi_transfer_order t
-- JOIN psi_warehouse_merchant_rel fa ON t.from_unit_id=fa.warehouse_id
-- JOIN psi_warehouse_merchant_rel fb ON t.to_unit_id=fb.warehouse_id
-- JOIN psi_merchant a ON fa.merchant_id=a.id
-- JOIN psi_merchant b ON fb.merchant_id=b.id
-- GROUP BY a.id,b.id;
