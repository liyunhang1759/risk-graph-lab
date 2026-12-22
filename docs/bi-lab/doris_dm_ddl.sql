-- ============================================================
-- 南宁机场 RPSA 项目 · 集市层(DM)指标表 Doris DDL
-- 来源: cdm_dm集市层hive迁移dws任务配置.json + job包ETL脚本
-- 生成时间: 2026-12-21
-- 说明: 字段类型根据字段名与脚本注释智能推断，部署时可按实际调整
-- ============================================================

CREATE DATABASE IF NOT EXISTS `nng_dm`;
USE `nng_dm`;

-- 目标表: dm.dm_bm_sys_dict_data_dtl  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_bm_sys_dict_data_dtl`;
CREATE TABLE `nng_dm`.`dm_bm_sys_dict_data_dtl` (
    `dict_code` VARCHAR(64) COMMENT '字典编码（主键）',
    `creator` VARCHAR(64) COMMENT '创建者',
    `create_time` DATETIME COMMENT '创建时间',
    `updater` VARCHAR(64) COMMENT '更新者',
    `update_time` DATETIME COMMENT '更新时间',
    `dict_sort` VARCHAR(64) COMMENT '排序号',
    `dict_label` VARCHAR(128) COMMENT '字典标签',
    `dict_value` VARCHAR(128) COMMENT '字典键值',
    `dict_type` VARCHAR(128) COMMENT '字典类型',
    `css_class` VARCHAR(64),
    `list_class` VARCHAR(64),
    `is_default` BIGINT COMMENT '是否为默认选项',
    `sys_dict_data_status` VARCHAR(128),
    `sys_dict_data_remark` VARCHAR(64),
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_bm_sys_dict_data_dtl'
DUPLICATE KEY(`dict_code`, `creator`, `create_time`)
DISTRIBUTED BY HASH(`dict_code`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_bm_sys_user_info_dtl  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_bm_sys_user_info_dtl`;
CREATE TABLE `nng_dm`.`dm_bm_sys_user_info_dtl` (
    `user_info_id` VARCHAR(64) COMMENT '用户ID（自然键）',
    `creator` VARCHAR(64) COMMENT '创建者',
    `create_time` DATETIME COMMENT '创建时间',
    `updater` VARCHAR(64) COMMENT '更新者',
    `update_time` DATETIME COMMENT '更新时间',
    `is_delete` BIGINT COMMENT '是否删除标志',
    `dept_id` VARCHAR(64) COMMENT '部门ID',
    `user_name` VARCHAR(128) COMMENT '用户账号',
    `nick_name` VARCHAR(128),
    `user_type` VARCHAR(128),
    `email` VARCHAR(64) COMMENT '邮箱',
    `phonenumber` VARCHAR(64),
    `sex` VARCHAR(64) COMMENT '性别',
    `avatar` VARCHAR(64),
    `password` VARCHAR(64),
    `sys_user_status` VARCHAR(128) COMMENT '账号状态（sys_user）',
    `login_ip` VARCHAR(64),
    `login_date` DATE,
    `sys_user_remark` VARCHAR(64),
    `id_no` VARCHAR(64),
    `badge_no` VARCHAR(64) COMMENT '工牌号',
    `post_level_key` VARCHAR(64),
    `open_id` VARCHAR(64),
    `belong_airport_key` VARCHAR(64) COMMENT '所属机场键值',
    `oa_login_name` VARCHAR(128),
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_bm_sys_user_info_dtl'
DUPLICATE KEY(`user_info_id`, `creator`, `create_time`)
DISTRIBUTED BY HASH(`user_info_id`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_emergency_cover_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_emergency_cover_stat_m`;
CREATE TABLE `nng_dm`.`dm_hrm_emergency_cover_stat_m` (
    `stat_month` VARCHAR(10) COMMENT '账期 主键；合同生效日归期 yyyy-MM',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `dept_sk` VARCHAR(64) COMMENT '部门代理键',
    `emergency_trainee_cnt` BIGINT COMMENT '应急培训参与人数',
    `emp_total_cnt` BIGINT COMMENT '在册人数',
    `emergency_coverage_rate` DECIMAL(18,2) COMMENT '员工应急预案培训参与率(%)',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_emergency_cover_stat_m'
DUPLICATE KEY(`stat_month`, `org_sk`, `dept_sk`)
DISTRIBUTED BY HASH(`stat_month`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_emergency_exam_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_emergency_exam_stat_m`;
CREATE TABLE `nng_dm`.`dm_hrm_emergency_exam_stat_m` (
    `stat_month` VARCHAR(10) COMMENT '账期 主键；合同生效日归期 yyyy-MM',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `exam_sk` VARCHAR(64) COMMENT '考试代理键',
    `examinee_cnt` BIGINT COMMENT '参考人数',
    `qualified_cnt` BIGINT COMMENT '合格人数',
    `exam_pass_rate` DECIMAL(18,2) COMMENT '二级单位预案考试培训合格率(%)',
    `second_org_code` VARCHAR(64) COMMENT '二级单位编码',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_emergency_exam_stat_m'
DUPLICATE KEY(`stat_month`, `org_sk`, `exam_sk`)
DISTRIBUTED BY HASH(`stat_month`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_emergency_session_stat_d  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_emergency_session_stat_d`;
CREATE TABLE `nng_dm`.`dm_hrm_emergency_session_stat_d` (
    `stat_period` VARCHAR(10) COMMENT '统计期间键',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `train_plan_id` VARCHAR(64) COMMENT '预案代理键(培训计划)',
    `session_cnt` BIGINT COMMENT '当期场次',
    `session_cnt_cum` VARCHAR(64) COMMENT '累计场次',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_emergency_session_stat_d'
DUPLICATE KEY(`stat_period`, `org_sk`, `train_plan_id`)
DISTRIBUTED BY HASH(`stat_period`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_emergency_session_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_emergency_session_stat_m`;
CREATE TABLE `nng_dm`.`dm_hrm_emergency_session_stat_m` (
    `stat_period` VARCHAR(10) COMMENT '统计期间键',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `train_plan_id` VARCHAR(64) COMMENT '预案代理键(培训计划)',
    `session_cnt` BIGINT COMMENT '当期场次',
    `session_cnt_cum` VARCHAR(64) COMMENT '累计场次',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_emergency_session_stat_m'
DUPLICATE KEY(`stat_period`, `org_sk`, `train_plan_id`)
DISTRIBUTED BY HASH(`stat_period`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_emergency_session_stat_y  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_emergency_session_stat_y`;
CREATE TABLE `nng_dm`.`dm_hrm_emergency_session_stat_y` (
    `stat_period` VARCHAR(10) COMMENT '统计期间键',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `train_plan_id` VARCHAR(64) COMMENT '预案代理键(培训计划)',
    `session_cnt` BIGINT COMMENT '当期场次',
    `session_cnt_cum` VARCHAR(64) COMMENT '累计场次',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_emergency_session_stat_y'
DUPLICATE KEY(`stat_period`, `org_sk`, `train_plan_id`)
DISTRIBUTED BY HASH(`stat_period`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_emp_org_snapshot_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_emp_org_snapshot_stat_m`;
CREATE TABLE `nng_dm`.`dm_hrm_emp_org_snapshot_stat_m` (
    `emp_sk` VARCHAR(64) COMMENT '员工代理键',
    `month_sk` VARCHAR(64) COMMENT '月份键',
    `user_info_id` VARCHAR(64) COMMENT '用户ID（自然键）',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `org_path_code` VARCHAR(64) COMMENT '层级路径编码',
    `duty` VARCHAR(128) COMMENT '职务',
    `post_level` VARCHAR(128) COMMENT '职级',
    `identity` VARCHAR(128) COMMENT '用工身份编码',
    `emp_status` VARCHAR(128) COMMENT '账号状态（标准化）',
    `is_employee` BIGINT COMMENT '是否机场自有员工',
    `is_on_duty` BIGINT COMMENT '是否在册（分母口径）',
    `hire_months` VARCHAR(64) COMMENT '司龄（月）   用进入集团工作时间和当日相减',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_emp_org_snapshot_stat_m'
DUPLICATE KEY(`emp_sk`, `month_sk`, `user_info_id`)
DISTRIBUTED BY HASH(`emp_sk`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_exam_pass_rate_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_exam_pass_rate_stat_m`;
CREATE TABLE `nng_dm`.`dm_hrm_exam_pass_rate_stat_m` (
    `stat_period` VARCHAR(10) COMMENT '统计期间键',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `dept_sk` VARCHAR(64) COMMENT '部门代理键',
    `exam_sk` VARCHAR(64) COMMENT '考试代理键',
    `train_category` VARCHAR(64) COMMENT '培训分类',
    `exam_submit_cnt` BIGINT COMMENT '已交卷人次',
    `pass_cnt` BIGINT COMMENT '通过人数',
    `pass_rate` DECIMAL(18,2) COMMENT '考试通过率(%)',
    `first_pass_rate` DECIMAL(18,2) COMMENT '首考通过率(%)',
    `pass_rate_best` DECIMAL(18,2) COMMENT '最高分口径通过率(%)',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_exam_pass_rate_stat_m'
DUPLICATE KEY(`stat_period`, `org_sk`, `dept_sk`)
DISTRIBUTED BY HASH(`stat_period`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_exam_pass_rate_stat_q  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_exam_pass_rate_stat_q`;
CREATE TABLE `nng_dm`.`dm_hrm_exam_pass_rate_stat_q` (
    `stat_period` VARCHAR(10) COMMENT '统计期间键',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `dept_sk` VARCHAR(64) COMMENT '部门代理键',
    `exam_sk` VARCHAR(64) COMMENT '考试代理键',
    `train_category` VARCHAR(64) COMMENT '培训分类',
    `exam_submit_cnt` BIGINT COMMENT '已交卷人次',
    `pass_cnt` BIGINT COMMENT '通过人数',
    `pass_rate` DECIMAL(18,2) COMMENT '考试通过率(%)',
    `first_pass_rate` DECIMAL(18,2) COMMENT '首考通过率(%)',
    `pass_rate_best` DECIMAL(18,2) COMMENT '最高分口径通过率(%)',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_exam_pass_rate_stat_q'
DUPLICATE KEY(`stat_period`, `org_sk`, `dept_sk`)
DISTRIBUTED BY HASH(`stat_period`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_exam_pass_rate_stat_y  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_exam_pass_rate_stat_y`;
CREATE TABLE `nng_dm`.`dm_hrm_exam_pass_rate_stat_y` (
    `stat_period` VARCHAR(10) COMMENT '统计期间键',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `dept_sk` VARCHAR(64) COMMENT '部门代理键',
    `exam_sk` VARCHAR(64) COMMENT '考试代理键',
    `train_category` VARCHAR(64) COMMENT '培训分类',
    `exam_submit_cnt` BIGINT COMMENT '已交卷人次',
    `pass_cnt` BIGINT COMMENT '通过人数',
    `pass_rate` DECIMAL(18,2) COMMENT '考试通过率(%)',
    `first_pass_rate` DECIMAL(18,2) COMMENT '首考通过率(%)',
    `pass_rate_best` DECIMAL(18,2) COMMENT '最高分口径通过率(%)',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_exam_pass_rate_stat_y'
DUPLICATE KEY(`stat_period`, `org_sk`, `dept_sk`)
DISTRIBUTED BY HASH(`stat_period`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_exam_record_detail_dtl  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_exam_record_detail_dtl`;
CREATE TABLE `nng_dm`.`dm_hrm_exam_record_detail_dtl` (
    `exam_record_id` VARCHAR(64) COMMENT '考试记录ID',
    `exam_sk` VARCHAR(64) COMMENT '考试代理键',
    `paper_sk` VARCHAR(64) COMMENT '考卷代理键',
    `emp_sk` VARCHAR(64) COMMENT '员工代理键',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `date_sk` VARCHAR(64) COMMENT '考试日期键',
    `month_sk` VARCHAR(64) COMMENT '月份键',
    `exam_type_sk` VARCHAR(64) COMMENT '考试类型代理键',
    `is_emergency` BIGINT COMMENT '是否应急类考试',
    `paper_total_score` VARCHAR(64) COMMENT '卷面总分',
    `total_score` VARCHAR(64) COMMENT '考试得分',
    `score_rate` DECIMAL(18,2) COMMENT '得分率（%）',
    `pass_flag` VARCHAR(64) COMMENT '是否及格',
    `is_full_score` BIGINT COMMENT '是否满分',
    `reexam_tag` VARCHAR(64) COMMENT '重考序号',
    `answer_duration` VARCHAR(64) COMMENT '答题时长（分钟）',
    `record_status` VARCHAR(128) COMMENT '记录状态',
    `submit_time` DATETIME COMMENT '交卷时间',
    `second_org_code` VARCHAR(64) COMMENT '二级单位编码',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_exam_record_detail_dtl'
DUPLICATE KEY(`exam_record_id`, `exam_sk`, `paper_sk`)
DISTRIBUTED BY HASH(`exam_record_id`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_passport_pass_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_passport_pass_stat_m`;
CREATE TABLE `nng_dm`.`dm_hrm_passport_pass_stat_m` (
    `stat_period` VARCHAR(10) COMMENT '统计期间键',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `passport_type` VARCHAR(128) COMMENT '办证类型',
    `passport_qual_sk` VARCHAR(64) COMMENT '通行证资质代理键',
    `enroll_cnt` BIGINT COMMENT '报名人数',
    `pass_cnt` BIGINT COMMENT '通过人数',
    `pass_rate` DECIMAL(18,2) COMMENT '考试通过率(%)',
    `should_cert_cnt` BIGINT COMMENT '应持证人数',
    `cert_hold_cnt` BIGINT COMMENT '持有效证人数',
    `cert_hold_rate` DECIMAL(18,2) COMMENT '持证率(%)',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_passport_pass_stat_m'
DUPLICATE KEY(`stat_period`, `org_sk`, `passport_type`)
DISTRIBUTED BY HASH(`stat_period`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_passport_pass_stat_q  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_passport_pass_stat_q`;
CREATE TABLE `nng_dm`.`dm_hrm_passport_pass_stat_q` (
    `stat_period` VARCHAR(10) COMMENT '统计期间键',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `passport_type` VARCHAR(128) COMMENT '办证类型',
    `passport_qual_sk` VARCHAR(64) COMMENT '通行证资质代理键',
    `enroll_cnt` BIGINT COMMENT '报名人数',
    `pass_cnt` BIGINT COMMENT '通过人数',
    `pass_rate` DECIMAL(18,2) COMMENT '考试通过率(%)',
    `should_cert_cnt` BIGINT COMMENT '应持证人数',
    `cert_hold_cnt` BIGINT COMMENT '持有效证人数',
    `cert_hold_rate` DECIMAL(18,2) COMMENT '持证率(%)',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_passport_pass_stat_q'
DUPLICATE KEY(`stat_period`, `org_sk`, `passport_type`)
DISTRIBUTED BY HASH(`stat_period`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_passport_pass_stat_y  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_passport_pass_stat_y`;
CREATE TABLE `nng_dm`.`dm_hrm_passport_pass_stat_y` (
    `stat_period` VARCHAR(10) COMMENT '统计期间键',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `passport_type` VARCHAR(128) COMMENT '办证类型',
    `passport_qual_sk` VARCHAR(64) COMMENT '通行证资质代理键',
    `enroll_cnt` BIGINT COMMENT '报名人数',
    `pass_cnt` BIGINT COMMENT '通过人数',
    `pass_rate` DECIMAL(18,2) COMMENT '考试通过率(%)',
    `should_cert_cnt` BIGINT COMMENT '应持证人数',
    `cert_hold_cnt` BIGINT COMMENT '持有效证人数',
    `cert_hold_rate` DECIMAL(18,2) COMMENT '持证率(%)',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_passport_pass_stat_y'
DUPLICATE KEY(`stat_period`, `org_sk`, `passport_type`)
DISTRIBUTED BY HASH(`stat_period`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_qual_passport_status_dtl  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_qual_passport_status_dtl`;
CREATE TABLE `nng_dm`.`dm_hrm_qual_passport_status_dtl` (
    `exam_sk` VARCHAR(64) COMMENT '考试代理键',
    `emp_sk` VARCHAR(64) COMMENT '员工代理键',
    `qual_sk` VARCHAR(64) COMMENT '资质代理键',
    `passport_type` VARCHAR(128) COMMENT '办证类型',
    `passport_no` VARCHAR(64) COMMENT '证件号',
    `org_name` VARCHAR(128) COMMENT '单位名称',
    `train_date` DATE COMMENT '培训时间',
    `train_teacher` VARCHAR(128) COMMENT '培训教员',
    `is_blacklist` BIGINT COMMENT '是否黑名单',
    `pass_flag` VARCHAR(64) COMMENT '是否及格',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_qual_passport_status_dtl'
DUPLICATE KEY(`exam_sk`, `emp_sk`, `qual_sk`)
DISTRIBUTED BY HASH(`exam_sk`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_trn_plan_progress_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_trn_plan_progress_stat_m`;
CREATE TABLE `nng_dm`.`dm_hrm_trn_plan_progress_stat_m` (
    `stat_period` VARCHAR(10) COMMENT '统计期间键',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `dept_sk` VARCHAR(64) COMMENT '部门代理键',
    `train_category` VARCHAR(64) COMMENT '培训分类',
    `train_nature` VARCHAR(64) COMMENT '培训性质',
    `should_train_cnt` BIGINT COMMENT '应学人数',
    `should_study_hours` DECIMAL(18,2) COMMENT '应完成学时',
    `actual_study_hours` DECIMAL(18,2) COMMENT '实际学习时长(学时)',
    `train_plan_finish_rate` DECIMAL(18,2) COMMENT '培训计划完成率(%)',
    `plan_study_hours` DECIMAL(18,2) COMMENT '参考计划学时',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_trn_plan_progress_stat_m'
DUPLICATE KEY(`stat_period`, `org_sk`, `dept_sk`)
DISTRIBUTED BY HASH(`stat_period`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_trn_plan_progress_stat_q  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_trn_plan_progress_stat_q`;
CREATE TABLE `nng_dm`.`dm_hrm_trn_plan_progress_stat_q` (
    `stat_period` VARCHAR(10) COMMENT '统计期间键',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `dept_sk` VARCHAR(64) COMMENT '部门代理键',
    `train_category` VARCHAR(64) COMMENT '培训分类',
    `train_nature` VARCHAR(64) COMMENT '培训性质',
    `should_train_cnt` BIGINT COMMENT '应学人数',
    `should_study_hours` DECIMAL(18,2) COMMENT '应完成学时',
    `actual_study_hours` DECIMAL(18,2) COMMENT '实际学习时长(学时)',
    `train_plan_finish_rate` DECIMAL(18,2) COMMENT '培训计划完成率(%)',
    `plan_study_hours` DECIMAL(18,2) COMMENT '参考计划学时',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_trn_plan_progress_stat_q'
DUPLICATE KEY(`stat_period`, `org_sk`, `dept_sk`)
DISTRIBUTED BY HASH(`stat_period`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_trn_plan_progress_stat_y  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_trn_plan_progress_stat_y`;
CREATE TABLE `nng_dm`.`dm_hrm_trn_plan_progress_stat_y` (
    `stat_period` VARCHAR(10) COMMENT '统计期间键',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `dept_sk` VARCHAR(64) COMMENT '部门代理键',
    `train_category` VARCHAR(64) COMMENT '培训分类',
    `train_nature` VARCHAR(64) COMMENT '培训性质',
    `should_train_cnt` BIGINT COMMENT '应学人数',
    `should_study_hours` DECIMAL(18,2) COMMENT '应完成学时',
    `actual_study_hours` DECIMAL(18,2) COMMENT '实际学习时长(学时)',
    `train_plan_finish_rate` DECIMAL(18,2) COMMENT '培训计划完成率(%)',
    `plan_study_hours` DECIMAL(18,2) COMMENT '参考计划学时',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_trn_plan_progress_stat_y'
DUPLICATE KEY(`stat_period`, `org_sk`, `dept_sk`)
DISTRIBUTED BY HASH(`stat_period`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_hrm_trn_task_exec_detail_dtl  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_hrm_trn_task_exec_detail_dtl`;
CREATE TABLE `nng_dm`.`dm_hrm_trn_task_exec_detail_dtl` (
    `exec_id` VARCHAR(64) COMMENT '执行记录ID',
    `task_sk` VARCHAR(64) COMMENT '培训任务代理键',
    `plan_sk` VARCHAR(64) COMMENT '培训计划代理键',
    `emp_sk` VARCHAR(64) COMMENT '员工代理键',
    `org_sk` VARCHAR(64) COMMENT '所属组织代理键',
    `date_sk` VARCHAR(64) COMMENT '考试日期键',
    `month_sk` VARCHAR(64) COMMENT '月份键',
    `task_category_sk` VARCHAR(64) COMMENT '培训分类代理键',
    `is_emergency` BIGINT COMMENT '是否应急类考试',
    `require_courseware_cnt` BIGINT COMMENT '应学课件数',
    `learned_courseware_cnt` BIGINT COMMENT '已学课件数',
    `study_duration` VARCHAR(64) COMMENT '累计学习时长（分钟）',
    `study_progress` VARCHAR(64) COMMENT '学习进度（%）',
    `study_status` VARCHAR(128) COMMENT '学习状态',
    `is_completed` BIGINT COMMENT '是否完成',
    `is_overtime` BIGINT COMMENT '是否超时未完成',
    `is_attended` BIGINT COMMENT '是否参训',
    `first_study_time` DATETIME COMMENT '首次学习时间',
    `last_study_time` DATETIME COMMENT '最后学习时间',
    `second_org_code` VARCHAR(64) COMMENT '二级单位编码',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_hrm_trn_task_exec_detail_dtl'
DUPLICATE KEY(`exec_id`, `task_sk`, `plan_sk`)
DISTRIBUTED BY HASH(`exec_id`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_asset_utilize_day_dtl  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_asset_utilize_day_dtl`;
CREATE TABLE `nng_dm`.`dm_nbs_asset_utilize_day_dtl` (
    `stat_date` DATE COMMENT '统计日期',
    `lease_unit_id` VARCHAR(64) COMMENT '铺位ID',
    `unit_sk` VARCHAR(64) COMMENT '铺位代理键',
    `building_id` VARCHAR(64) COMMENT '楼栋ID',
    `building_name` VARCHAR(128) COMMENT '楼栋名称',
    `floor_id` VARCHAR(64) COMMENT '楼层ID',
    `floor_name` VARCHAR(128) COMMENT '楼层名称',
    `floor_sk` VARCHAR(64) COMMENT '楼层代理键',
    `business_format_id` VARCHAR(64) COMMENT '业态ID',
    `business_format_name` VARCHAR(128) COMMENT '业态名称',
    `lease_area` DECIMAL(18,2) COMMENT '租赁面积',
    `gross_area` DECIMAL(18,2) COMMENT '建筑面积',
    `unit_status_name` VARCHAR(128) COMMENT '单元状态名称',
    `is_vacant` BIGINT COMMENT '是否空置',
    `is_signed` BIGINT COMMENT '是否已签约',
    `is_rentable` BIGINT COMMENT '是否可租',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_asset_utilize_day_dtl'
DUPLICATE KEY(`stat_date`, `lease_unit_id`, `unit_sk`)
DISTRIBUTED BY HASH(`stat_date`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_asset_utilize_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_asset_utilize_stat_m`;
CREATE TABLE `nng_dm`.`dm_nbs_asset_utilize_stat_m` (
    `month_code` VARCHAR(64) COMMENT '账期 主键',
    `building_id` VARCHAR(64) COMMENT '楼栋ID',
    `building_name` VARCHAR(128) COMMENT '楼栋名称',
    `floor_id` VARCHAR(64) COMMENT '楼层ID',
    `floor_name` VARCHAR(128) COMMENT '楼层名称',
    `business_format_id` VARCHAR(64) COMMENT '业态ID',
    `business_format_name` VARCHAR(128) COMMENT '业态名称',
    `stat_day_qty` BIGINT COMMENT '统计天数',
    `unit_qty` BIGINT COMMENT '商铺数（ 限定单元类型=商铺，与指标口径 unit_type=1 对齐   期末',
    `total_area` DECIMAL(18,2) COMMENT '商业面积 期末时点=统计期末T-1单分区SUM(租赁面积)，不再按天求日均；指标',
    `rentable_area` DECIMAL(18,2) COMMENT '可租面积 期末时点=T-1单分区内is_rentable=1铺位面积合计，不再除',
    `vacant_area` DECIMAL(18,2) COMMENT '空置面积   期末时点=T-1单分区内is_vacant=1铺位面积合计，不再除',
    `vacant_rate` DECIMAL(18,2) COMMENT '空铺率    分子/分母/守卫均限定期末T-1单分区，与vacant_area/',
    `open_rate` DECIMAL(18,2) COMMENT '开店率（ 分子同步限定 is_rentable=1，与分母同范围）    分子/',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_asset_utilize_stat_m'
DUPLICATE KEY(`month_code`, `building_id`, `building_name`)
DISTRIBUTED BY HASH(`month_code`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_lease_contract_dtl  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_lease_contract_dtl`;
CREATE TABLE `nng_dm`.`dm_nbs_lease_contract_dtl` (
    `contract_info_id` VARCHAR(64) COMMENT '合同信息ID',
    `contract_sk` VARCHAR(64) COMMENT '合同代理键',
    `contract_id` VARCHAR(64) COMMENT '合同编号',
    `contract_no` VARCHAR(64) COMMENT '合同号',
    `contract_status_name` VARCHAR(128) COMMENT '合同状态名称',
    `contract_category_name` VARCHAR(128) COMMENT '合同分类名称',
    `tenant_sk` VARCHAR(64) COMMENT '商户代理键',
    `tenant_name` VARCHAR(128) COMMENT '商户名称',
    `lease_unit_name` VARCHAR(128) COMMENT '租赁单元名称',
    `unit_sk` VARCHAR(64) COMMENT '铺位代理键',
    `lease_area` DECIMAL(18,2) COMMENT '租赁面积',
    `contract_start_date` DATE COMMENT '合同开始日期',
    `contract_end_date` DATE COMMENT '合同结束日期',
    `contract_term_days` VARCHAR(64) COMMENT '合同天数',
    `term_year_cnt` BIGINT COMMENT '合同期年数',
    `actual_rent` VARCHAR(64) COMMENT '实际租金',
    `commission_rate` DECIMAL(18,2) COMMENT '抽成比例',
    `avg_term_flag` VARCHAR(64) COMMENT '平均合同期基准',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_lease_contract_dtl'
DUPLICATE KEY(`contract_info_id`, `contract_sk`, `contract_id`)
DISTRIBUTED BY HASH(`contract_info_id`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_lease_contract_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_lease_contract_stat_m`;
CREATE TABLE `nng_dm`.`dm_nbs_lease_contract_stat_m` (
    `stat_month` VARCHAR(10) COMMENT '账期 主键；合同生效日归期 yyyy-MM',
    `business_format_id` VARCHAR(64) COMMENT '业态ID',
    `business_format_name` VARCHAR(128) COMMENT '业态名称',
    `floor_id` VARCHAR(64) COMMENT '楼层ID',
    `contract_category_name` VARCHAR(128) COMMENT '合同分类名称',
    `business_mode` VARCHAR(64) COMMENT '经营模式 钻取',
    `contract_qty` BIGINT COMMENT '合同数',
    `avg_term_days` VARCHAR(64) COMMENT '平均合同天数',
    `avg_term_year` VARCHAR(10) COMMENT '平均合同期(年) 指标落地字段',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_lease_contract_stat_m'
DUPLICATE KEY(`stat_month`, `business_format_id`, `business_format_name`)
DISTRIBUTED BY HASH(`stat_month`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_lease_income_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_lease_income_stat_m`;
CREATE TABLE `nng_dm`.`dm_nbs_lease_income_stat_m` (
    `contract_info_id` VARCHAR(64) COMMENT '合同信息ID',
    `period_month` VARCHAR(10) COMMENT '账期 主键',
    `contract_no` VARCHAR(64) COMMENT '合同号',
    `unit_sk` VARCHAR(64) COMMENT '铺位代理键',
    `business_format_id` VARCHAR(64) COMMENT '业态ID',
    `business_format_name` VARCHAR(128) COMMENT '业态名称',
    `lease_area` DECIMAL(18,2) COMMENT '租赁面积',
    `line_qty` BIGINT COMMENT '结算行数',
    `revenue_total` VARCHAR(64) COMMENT '收入合计',
    `fixed_rent_revenue` VARCHAR(64) COMMENT '固定租金收入',
    `commission_rent_revenue` VARCHAR(64) COMMENT '抽成租金收入',
    `marketing_fee_revenue` VARCHAR(64) COMMENT '营销费收入',
    `shop_rent_income` VARCHAR(64) COMMENT '店铺租金收入',
    `unit_area_rent` DECIMAL(18,2) COMMENT '单位面积租金',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_lease_income_stat_m'
DUPLICATE KEY(`contract_info_id`, `period_month`, `contract_no`)
DISTRIBUTED BY HASH(`contract_info_id`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_member_active_stat_d  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_member_active_stat_d`;
CREATE TABLE `nng_dm`.`dm_nbs_member_active_stat_d` (
    `stat_date` DATE COMMENT '统计日期',
    `channel_code` VARCHAR(64) COMMENT '渠道编码 主键',
    `member_qty` BIGINT COMMENT '会员数',
    `active_member_qty` BIGINT COMMENT '活跃会员数',
    `order_qty` BIGINT COMMENT '订单数',
    `pay_amt` DECIMAL(18,2) COMMENT '消费金额',
    `avg_order_amt` DECIMAL(18,2) COMMENT '客单价',
    `repeat_member_qty` BIGINT COMMENT '复购会员数',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_member_active_stat_d'
DUPLICATE KEY(`stat_date`, `channel_code`, `member_qty`)
DISTRIBUTED BY HASH(`stat_date`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_member_active_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_member_active_stat_m`;
CREATE TABLE `nng_dm`.`dm_nbs_member_active_stat_m` (
    `month_code` VARCHAR(64) COMMENT '账期 主键',
    `channel_code` VARCHAR(64) COMMENT '渠道编码 主键',
    `member_qty` BIGINT COMMENT '会员数',
    `active_member_qty` BIGINT COMMENT '活跃会员数',
    `order_qty` BIGINT COMMENT '订单数',
    `pay_amt` DECIMAL(18,2) COMMENT '消费金额',
    `avg_order_amt` DECIMAL(18,2) COMMENT '客单价',
    `repeat_member_qty` BIGINT COMMENT '复购会员数',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_member_active_stat_m'
DUPLICATE KEY(`month_code`, `channel_code`, `member_qty`)
DISTRIBUTED BY HASH(`month_code`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_member_active_stat_q  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_member_active_stat_q`;
CREATE TABLE `nng_dm`.`dm_nbs_member_active_stat_q` (
    `quarter_code` VARCHAR(64) COMMENT '统计季度 主键',
    `channel_code` VARCHAR(64) COMMENT '渠道编码 主键',
    `member_qty` BIGINT COMMENT '会员数',
    `active_member_qty` BIGINT COMMENT '活跃会员数',
    `order_qty` BIGINT COMMENT '订单数',
    `pay_amt` DECIMAL(18,2) COMMENT '消费金额',
    `avg_order_amt` DECIMAL(18,2) COMMENT '客单价',
    `repeat_member_qty` BIGINT COMMENT '复购会员数',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_member_active_stat_q'
DUPLICATE KEY(`quarter_code`, `channel_code`, `member_qty`)
DISTRIBUTED BY HASH(`quarter_code`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_member_active_stat_y  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_member_active_stat_y`;
CREATE TABLE `nng_dm`.`dm_nbs_member_active_stat_y` (
    `year_code` VARCHAR(64) COMMENT '统计年度 主键',
    `channel_code` VARCHAR(64) COMMENT '渠道编码 主键',
    `member_qty` BIGINT COMMENT '会员数',
    `active_member_qty` BIGINT COMMENT '活跃会员数',
    `order_qty` BIGINT COMMENT '订单数',
    `pay_amt` DECIMAL(18,2) COMMENT '消费金额',
    `avg_order_amt` DECIMAL(18,2) COMMENT '客单价',
    `repeat_member_qty` BIGINT COMMENT '复购会员数',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_member_active_stat_y'
DUPLICATE KEY(`year_code`, `channel_code`, `member_qty`)
DISTRIBUTED BY HASH(`year_code`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_open_merchant_stat_d  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_open_merchant_stat_d`;
CREATE TABLE `nng_dm`.`dm_nbs_open_merchant_stat_d` (
    `stat_date` DATE COMMENT '统计日期',
    `building_id` VARCHAR(64) COMMENT '楼栋ID',
    `building_name` VARCHAR(128) COMMENT '楼栋名称',
    `floor_id` VARCHAR(64) COMMENT '楼层ID',
    `floor_name` VARCHAR(128) COMMENT '楼层名称',
    `business_format_id` VARCHAR(64) COMMENT '业态ID',
    `business_format_name` VARCHAR(128) COMMENT '业态名称',
    `business_mode` VARCHAR(64) COMMENT '经营模式 钻取',
    `open_merchant_qty` BIGINT COMMENT '开业商户数；按租户去重，同一商户多铺位只计1户',
    `signed_unit_qty` BIGINT COMMENT '已签约铺位数 钻取',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_open_merchant_stat_d'
DUPLICATE KEY(`stat_date`, `building_id`, `building_name`)
DISTRIBUTED BY HASH(`stat_date`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_open_merchant_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_open_merchant_stat_m`;
CREATE TABLE `nng_dm`.`dm_nbs_open_merchant_stat_m` (
    `stat_month` VARCHAR(10) COMMENT '账期 主键；合同生效日归期 yyyy-MM',
    `building_id` VARCHAR(64) COMMENT '楼栋ID',
    `building_name` VARCHAR(128) COMMENT '楼栋名称',
    `floor_id` VARCHAR(64) COMMENT '楼层ID',
    `floor_name` VARCHAR(128) COMMENT '楼层名称',
    `business_format_id` VARCHAR(64) COMMENT '业态ID',
    `business_format_name` VARCHAR(128) COMMENT '业态名称',
    `business_mode` VARCHAR(64) COMMENT '经营模式 钻取',
    `open_merchant_qty` BIGINT COMMENT '开业商户数；按租户去重，同一商户多铺位只计1户',
    `signed_unit_qty` BIGINT COMMENT '已签约铺位数 钻取',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_open_merchant_stat_m'
DUPLICATE KEY(`stat_month`, `building_id`, `building_name`)
DISTRIBUTED BY HASH(`stat_month`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_open_merchant_stat_q  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_open_merchant_stat_q`;
CREATE TABLE `nng_dm`.`dm_nbs_open_merchant_stat_q` (
    `quarter_code` VARCHAR(64) COMMENT '统计季度 主键',
    `building_id` VARCHAR(64) COMMENT '楼栋ID',
    `building_name` VARCHAR(128) COMMENT '楼栋名称',
    `floor_id` VARCHAR(64) COMMENT '楼层ID',
    `floor_name` VARCHAR(128) COMMENT '楼层名称',
    `business_format_id` VARCHAR(64) COMMENT '业态ID',
    `business_format_name` VARCHAR(128) COMMENT '业态名称',
    `business_mode` VARCHAR(64) COMMENT '经营模式 钻取',
    `open_merchant_qty` BIGINT COMMENT '开业商户数；按租户去重，同一商户多铺位只计1户',
    `signed_unit_qty` BIGINT COMMENT '已签约铺位数 钻取',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_open_merchant_stat_q'
DUPLICATE KEY(`quarter_code`, `building_id`, `building_name`)
DISTRIBUTED BY HASH(`quarter_code`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_open_merchant_stat_y  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_open_merchant_stat_y`;
CREATE TABLE `nng_dm`.`dm_nbs_open_merchant_stat_y` (
    `year_code` VARCHAR(64) COMMENT '统计年度 主键',
    `building_id` VARCHAR(64) COMMENT '楼栋ID',
    `building_name` VARCHAR(128) COMMENT '楼栋名称',
    `floor_id` VARCHAR(64) COMMENT '楼层ID',
    `floor_name` VARCHAR(128) COMMENT '楼层名称',
    `business_format_id` VARCHAR(64) COMMENT '业态ID',
    `business_format_name` VARCHAR(128) COMMENT '业态名称',
    `business_mode` VARCHAR(64) COMMENT '经营模式 钻取',
    `open_merchant_qty` BIGINT COMMENT '开业商户数；按租户去重，同一商户多铺位只计1户',
    `signed_unit_qty` BIGINT COMMENT '已签约铺位数 钻取',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_open_merchant_stat_y'
DUPLICATE KEY(`year_code`, `building_id`, `building_name`)
DISTRIBUTED BY HASH(`year_code`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_rent_collect_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_rent_collect_stat_m`;
CREATE TABLE `nng_dm`.`dm_nbs_rent_collect_stat_m` (
    `contract_info_id` VARCHAR(64) COMMENT '合同信息ID',
    `contract_sk` VARCHAR(64) COMMENT '合同代理键',
    `contract_no` VARCHAR(64) COMMENT '合同号',
    `tenant_sk` VARCHAR(64) COMMENT '商户代理键',
    `tenant_name` VARCHAR(128) COMMENT '商户名称',
    `period_month` VARCHAR(10) COMMENT '账期 主键',
    `settle_qty` BIGINT COMMENT '结算笔数',
    `due_amount` DECIMAL(18,2) COMMENT '应收金额',
    `actual_receive_amt` DECIMAL(18,2) COMMENT '实收金额',
    `arrears_amount` DECIMAL(18,2) COMMENT '欠费金额',
    `sales_amount` DECIMAL(18,2) COMMENT '销售额',
    `commission_amount` DECIMAL(18,2) COMMENT '抽成金额',
    `collect_rate` DECIMAL(18,2) COMMENT '收缴率',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_rent_collect_stat_m'
DUPLICATE KEY(`contract_info_id`, `contract_sk`, `contract_no`)
DISTRIBUTED BY HASH(`contract_info_id`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_rent_sale_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_rent_sale_stat_m`;
CREATE TABLE `nng_dm`.`dm_nbs_rent_sale_stat_m` (
    `stat_month` VARCHAR(10) COMMENT '账期 主键；合同生效日归期 yyyy-MM',
    `lease_unit_id` VARCHAR(64) COMMENT '铺位ID',
    `unit_sk` VARCHAR(64) COMMENT '铺位代理键',
    `business_format_id` VARCHAR(64) COMMENT '业态ID',
    `floor_id` VARCHAR(64) COMMENT '楼层ID',
    `rent_income_amt` DECIMAL(18,2) COMMENT '租金收入(三项)',
    `sales_amt` DECIMAL(18,2) COMMENT '销售金额',
    `rent_sale_rate` DECIMAL(18,2) COMMENT '租售比；分母为0置NULL',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_rent_sale_stat_m'
DUPLICATE KEY(`stat_month`, `lease_unit_id`, `unit_sk`)
DISTRIBUTED BY HASH(`stat_month`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_rent_sale_stat_q  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_rent_sale_stat_q`;
CREATE TABLE `nng_dm`.`dm_nbs_rent_sale_stat_q` (
    `quarter_code` VARCHAR(64) COMMENT '统计季度 主键',
    `lease_unit_id` VARCHAR(64) COMMENT '铺位ID',
    `unit_sk` VARCHAR(64) COMMENT '铺位代理键',
    `business_format_id` VARCHAR(64) COMMENT '业态ID',
    `floor_id` VARCHAR(64) COMMENT '楼层ID',
    `rent_income_amt` DECIMAL(18,2) COMMENT '租金收入(三项)',
    `sales_amt` DECIMAL(18,2) COMMENT '销售金额',
    `rent_sale_rate` DECIMAL(18,2) COMMENT '租售比；分母为0置NULL',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_rent_sale_stat_q'
DUPLICATE KEY(`quarter_code`, `lease_unit_id`, `unit_sk`)
DISTRIBUTED BY HASH(`quarter_code`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_rent_sale_stat_y  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_rent_sale_stat_y`;
CREATE TABLE `nng_dm`.`dm_nbs_rent_sale_stat_y` (
    `year_code` VARCHAR(64) COMMENT '统计年度 主键',
    `lease_unit_id` VARCHAR(64) COMMENT '铺位ID',
    `unit_sk` VARCHAR(64) COMMENT '铺位代理键',
    `business_format_id` VARCHAR(64) COMMENT '业态ID',
    `floor_id` VARCHAR(64) COMMENT '楼层ID',
    `rent_income_amt` DECIMAL(18,2) COMMENT '租金收入(三项)',
    `sales_amt` DECIMAL(18,2) COMMENT '销售金额',
    `rent_sale_rate` DECIMAL(18,2) COMMENT '租售比；分母为0置NULL',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_rent_sale_stat_y'
DUPLICATE KEY(`year_code`, `lease_unit_id`, `unit_sk`)
DISTRIBUTED BY HASH(`year_code`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_store_biz_day_dtl  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_store_biz_day_dtl`;
CREATE TABLE `nng_dm`.`dm_nbs_store_biz_day_dtl` (
    `lease_unit_id` VARCHAR(64) COMMENT '铺位ID',
    `unit_sk` VARCHAR(64) COMMENT '铺位代理键',
    `settlement_date` DATE COMMENT '营业日期 主键',
    `business_format_name` VARCHAR(128) COMMENT '业态名称',
    `floor_name` VARCHAR(128) COMMENT '楼层名称',
    `lease_area` DECIMAL(18,2) COMMENT '租赁面积',
    `sales_count_qty` BIGINT COMMENT '销售笔数',
    `sales_amt` DECIMAL(18,2) COMMENT '销售金额',
    `return_amt` DECIMAL(18,2) COMMENT '退货金额',
    `net_amt` DECIMAL(18,2) COMMENT '净营业额',
    `avg_order_amt` DECIMAL(18,2) COMMENT '客单价',
    `sales_per_sqm` VARCHAR(64) COMMENT '坪效',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_store_biz_day_dtl'
DUPLICATE KEY(`lease_unit_id`, `unit_sk`, `settlement_date`)
DISTRIBUTED BY HASH(`lease_unit_id`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_store_biz_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_store_biz_stat_m`;
CREATE TABLE `nng_dm`.`dm_nbs_store_biz_stat_m` (
    `lease_unit_id` VARCHAR(64) COMMENT '铺位ID',
    `unit_sk` VARCHAR(64) COMMENT '铺位代理键',
    `month_code` VARCHAR(64) COMMENT '账期 主键',
    `business_format_name` VARCHAR(128) COMMENT '业态名称',
    `floor_name` VARCHAR(128) COMMENT '楼层名称',
    `lease_area` DECIMAL(18,2) COMMENT '租赁面积',
    `biz_day_qty` BIGINT COMMENT '营业天数',
    `sales_count_qty` BIGINT COMMENT '销售笔数',
    `sales_amt` DECIMAL(18,2) COMMENT '销售金额',
    `return_amt` DECIMAL(18,2) COMMENT '退货金额',
    `net_amt` DECIMAL(18,2) COMMENT '净营业额',
    `avg_order_amt` DECIMAL(18,2) COMMENT '客单价',
    `avg_day_net_amt` DECIMAL(18,2) COMMENT '日均净营业额',
    `sales_per_sqm` VARCHAR(64) COMMENT '坪效',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_store_biz_stat_m'
DUPLICATE KEY(`lease_unit_id`, `unit_sk`, `month_code`)
DISTRIBUTED BY HASH(`lease_unit_id`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_nbs_tax_entity_period_stat_m  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_nbs_tax_entity_period_stat_m`;
CREATE TABLE `nng_dm`.`dm_nbs_tax_entity_period_stat_m` (
    `tax_entity` VARCHAR(128) COMMENT '纳税主体 主键',
    `tax_period` VARCHAR(10) COMMENT '税款所属期间 主键',
    `entity_sk` VARCHAR(64) COMMENT '纳税主体代理键',
    `org` VARCHAR(128) COMMENT '组织机构',
    `record_qty` BIGINT COMMENT '记录数',
    `revenue_amt` DECIMAL(18,2) COMMENT '营业收入',
    `profit_amt` DECIMAL(18,2) COMMENT '利润总额',
    `tax_payment_amt` DECIMAL(18,2) COMMENT '实缴税额',
    `tax_burden_rate` DECIMAL(18,2) COMMENT '税负率',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_nbs_tax_entity_period_stat_m'
DUPLICATE KEY(`tax_entity`, `tax_period`, `entity_sk`)
DISTRIBUTED BY HASH(`tax_entity`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_tt_study_stat_task_dtl  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_tt_study_stat_task_dtl`;
CREATE TABLE `nng_dm`.`dm_tt_study_stat_task_dtl` (
    `study_stat_task_id` VARCHAR(64) COMMENT 'id',
    `creator` VARCHAR(64) COMMENT '创建者',
    `create_time` DATETIME COMMENT '创建时间',
    `updater` VARCHAR(64) COMMENT '更新者',
    `update_time` DATETIME COMMENT '更新时间',
    `is_delete` BIGINT COMMENT '是否删除标志',
    `trainee_id` VARCHAR(64) COMMENT '培训人Id',
    `train_task_id` VARCHAR(64) COMMENT '培训任务Id',
    `study_begin_time` DATETIME COMMENT '学习开始时间',
    `study_end_time` DATETIME COMMENT '学习结束时间',
    `study_duration` VARCHAR(64) COMMENT '累计学习时长（分钟）',
    `study_stat_task_status` VARCHAR(128) COMMENT '状态:0=未开始，1=学习中，2=学习完成，-1=超时未完成',
    `version` VARCHAR(64) COMMENT '乐观锁版本',
    `study_stat_task_desc` VARCHAR(64) COMMENT '信息描述',
    `progress` VARCHAR(64) COMMENT '学习进度百分比',
    `learned_courseware_count` BIGINT COMMENT '已完成学习的课件数量',
    `study_courseware_count` BIGINT COMMENT '需要学习的课件数量',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_tt_study_stat_task_dtl'
DUPLICATE KEY(`study_stat_task_id`, `creator`, `create_time`)
DISTRIBUTED BY HASH(`study_stat_task_id`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_tt_train_plan_dtl  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_tt_train_plan_dtl`;
CREATE TABLE `nng_dm`.`dm_tt_train_plan_dtl` (
    `train_plan_id` VARCHAR(64) COMMENT '预案代理键(培训计划)',
    `creator` VARCHAR(64) COMMENT '创建者',
    `create_time` DATETIME COMMENT '创建时间',
    `updater` VARCHAR(64) COMMENT '更新者',
    `update_time` DATETIME COMMENT '更新时间',
    `is_delete` BIGINT COMMENT '是否删除标志',
    `train_plan_name` VARCHAR(128) COMMENT '计划名称',
    `train_category_key` VARCHAR(64) COMMENT '培训分类字典值',
    `train_nature_key` VARCHAR(64) COMMENT '培训性质字典值',
    `train_year` VARCHAR(10) COMMENT '培训年份',
    `plan_level_key` VARCHAR(64) COMMENT '计划级别字典值',
    `plan_content` VARCHAR(64) COMMENT '计划内容',
    `apply_object` VARCHAR(64) COMMENT '适用对象',
    `exam_time` DATETIME COMMENT '考试次数',
    `resp_dept_id` VARCHAR(64) COMMENT '责任部门Id',
    `train_dept_id` VARCHAR(64) COMMENT '培训部门Id',
    `parent_plan_id` VARCHAR(64) COMMENT '父部门',
    `belong_airport_key` VARCHAR(64) COMMENT '所属机场键值',
    `train_plan_remark` VARCHAR(64) COMMENT '备注',
    `version` VARCHAR(64) COMMENT '乐观锁版本',
    `train_plan_desc` VARCHAR(64) COMMENT '信息描述信息',
    `plan_study_hours` DECIMAL(18,2) COMMENT '参考计划学时',
    `train_begin_time` DATETIME COMMENT '培训开始日期',
    `train_end_time` DATETIME COMMENT '培训结束日期',
    `unstat_object` VARCHAR(64) COMMENT '不统计对象',
    `train_plan_status` VARCHAR(128) COMMENT '计划状态:0=新建，1=已启用, 2= 已完成',
    `create_dept_id` VARCHAR(64) COMMENT '创建人部门Id',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_tt_train_plan_dtl'
DUPLICATE KEY(`train_plan_id`, `creator`, `create_time`)
DISTRIBUTED BY HASH(`train_plan_id`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);

-- 目标表: dm.dm_tt_train_task_dtl  (迁移自 Hive 同表)
DROP TABLE IF EXISTS `nng_dm`.`dm_tt_train_task_dtl`;
CREATE TABLE `nng_dm`.`dm_tt_train_task_dtl` (
    `train_task_id` VARCHAR(64) COMMENT '培训任务Id',
    `creator` VARCHAR(64) COMMENT '创建者',
    `create_time` DATETIME COMMENT '创建时间',
    `updater` VARCHAR(64) COMMENT '更新者',
    `update_time` DATETIME COMMENT '更新时间',
    `is_delete` BIGINT COMMENT '是否删除标志',
    `train_task_name` VARCHAR(128) COMMENT '任务名称',
    `task_category_key` VARCHAR(64) COMMENT '任务分类字典值',
    `task_nature_key` VARCHAR(64) COMMENT '任务性质字典值',
    `task_level_key` VARCHAR(64) COMMENT '任务级别字典值',
    `subplan_id` VARCHAR(64) COMMENT '绑定培训子计划Id',
    `train_dept_id` VARCHAR(64) COMMENT '培训部门Id',
    `lecturer_user_id` VARCHAR(64) COMMENT '教育者用户ID',
    `lecturer_id` VARCHAR(64) COMMENT '教育者部门Id',
    `task_begin_date` DATE COMMENT '任务开始日期',
    `task_end_date` DATE COMMENT '任务结束日期',
    `train_method_key` VARCHAR(64) COMMENT '教育方式字典值',
    `train_place` VARCHAR(64) COMMENT '教育方式',
    `train_duration` VARCHAR(64) COMMENT '教育时长',
    `belong_airport_key` VARCHAR(64) COMMENT '所属机场键值',
    `task_desc` VARCHAR(64) COMMENT '任务描述',
    `overtime_flag` VARCHAR(64) COMMENT '是否允许超时完成：0=不允许，1=允许',
    `vcr_drag_flag` VARCHAR(64) COMMENT '视频是否允许拖动：0=不允许，1=允许',
    `doc_study_time_required` VARCHAR(64) COMMENT '文档最少观看时长要求',
    `vcr_whole_watch_flag` VARCHAR(64) COMMENT '是否看完整个视频: 0=否, 1=是',
    `linked_exam_flag` VARCHAR(64) COMMENT '是否关联考试:0=不关联，1=关联，考试不能选不关联的任务',
    `exam_time` DATETIME COMMENT '考试次数',
    `train_task_status` VARCHAR(128) COMMENT '状态：0=新建，1=已上架，2=已结束，-1=已下架，-2=已作废',
    `version` VARCHAR(64) COMMENT '乐观锁版本',
    `train_task_desc` VARCHAR(64) COMMENT '信息描述信息',
    `create_dept_id` VARCHAR(64) COMMENT '创建人部门Id',
    `airport_company_code` VARCHAR(64) COMMENT '成员单位三字码',
    `etl_time` DATETIME COMMENT '数据入仓时间',
    `p_date` VARCHAR(8)
)
COMMENT '集市层指标表 dm_tt_train_task_dtl'
DUPLICATE KEY(`train_task_id`, `creator`, `create_time`)
DISTRIBUTED BY HASH(`train_task_id`) BUCKETS 1
PROPERTIES (
    "replication_num" = "1"
);
