-- 集市层模拟种子数据（每表 3 行，供 SmartBI 报表展示）
USE `nng_dm`;

-- dm_bm_sys_dict_data_dtl
INSERT INTO `dm_bm_sys_dict_data_dtl` VALUES ('NNG', '正常', '2026-12-21 10:30:00', '正常', '2026-12-21 10:30:00', '1', '2', '正常', '是', '是', '是', 445, '是', 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_bm_sys_dict_data_dtl` VALUES ('NNG', '2', '2026-12-21 10:30:00', '2', '2026-12-21 10:30:00', '是', '2', '正常', '是', '2', '1', 153, '1', '2', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_bm_sys_dict_data_dtl` VALUES ('NNG', 'NNG', '2026-12-21 10:30:00', '是', '2026-12-21 10:30:00', '正常', '是', '1', '是', '2', '1', 4294, '是', '2', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_bm_sys_user_info_dtl
INSERT INTO `dm_bm_sys_user_info_dtl` VALUES ('M002', '2', '2026-12-21 10:30:00', '是', '2026-12-21 10:30:00', 3, 'B002', 'T1航站楼', '商业街A区', '是', '正常', '是', 'NNG', '是', '2', 'NNG', '是', '2026-12-21', '正常', '正常', '1', '1', 'M003', 'NNG', '商业街A区', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_bm_sys_user_info_dtl` VALUES ('M003', '是', '2026-12-21 10:30:00', '2', '2026-12-21 10:30:00', 2539, 'B001', '商业街B区', '商业街B区', '2', '是', '是', '1', '1', '2', '2', '正常', '2026-12-21', '正常', '正常', '1', 'NNG', 'M001', '2', 'T1航站楼', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_bm_sys_user_info_dtl` VALUES ('B002', '2', '2026-12-21 10:30:00', '1', '2026-12-21 10:30:00', 1669, 'B001', 'T2航站楼', 'T2航站楼', '正常', 'NNG', '正常', '是', '正常', '1', '是', 'NNG', '2026-12-21', 'NNG', 'NNG', '正常', '2', 'M002', '正常', 'T2航站楼', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_emergency_cover_stat_m
INSERT INTO `dm_hrm_emergency_cover_stat_m` VALUES ('202612', 'M001', 'M003', 4894, 4810, 28679.18, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_emergency_cover_stat_m` VALUES ('202612', 'M001', 'M002', 1562, 468, 4232.33, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_emergency_cover_stat_m` VALUES ('202612', 'B001', 'M001', 525, 4666, 3172.11, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_emergency_exam_stat_m
INSERT INTO `dm_hrm_emergency_exam_stat_m` VALUES ('202612', 'M002', 'M001', 1033, 4672, 45590.67, 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_emergency_exam_stat_m` VALUES ('202612', 'M002', 'M003', 1709, 1615, 18789.93, 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_emergency_exam_stat_m` VALUES ('202612', 'B002', 'M003', 0, 1966, 26162.71, 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_emergency_session_stat_d
INSERT INTO `dm_hrm_emergency_session_stat_d` VALUES ('202612', 'B001', 'B002', 4217, '1', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_emergency_session_stat_d` VALUES ('202612', 'M003', 'M003', 3518, '正常', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_emergency_session_stat_d` VALUES ('202612', 'M003', 'M002', 1094, '正常', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_emergency_session_stat_m
INSERT INTO `dm_hrm_emergency_session_stat_m` VALUES ('202612', 'M001', 'M001', 1018, '正常', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_emergency_session_stat_m` VALUES ('202612', 'M001', 'B001', 3169, '1', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_emergency_session_stat_m` VALUES ('202612', 'M003', 'B001', 3327, '正常', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_emergency_session_stat_y
INSERT INTO `dm_hrm_emergency_session_stat_y` VALUES ('202612', 'B001', 'B002', 4070, '是', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_emergency_session_stat_y` VALUES ('202612', 'B002', 'M002', 754, '2', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_emergency_session_stat_y` VALUES ('202612', 'M001', 'M002', 1521, '正常', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_emp_org_snapshot_stat_m
INSERT INTO `dm_hrm_emp_org_snapshot_stat_m` VALUES ('B002', 'B002', 'M002', 'M003', 'NNG', '正常', 'NNG', '1', 'NNG', 396, 4459, '202612', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_emp_org_snapshot_stat_m` VALUES ('B002', 'B001', 'B002', 'B001', 'NNG', '2', '是', '1', 'NNG', 2760, 4464, '202612', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_emp_org_snapshot_stat_m` VALUES ('B002', 'M001', 'B002', 'M002', 'NNG', '1', '正常', '是', 'NNG', 2680, 880, '202612', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_exam_pass_rate_stat_m
INSERT INTO `dm_hrm_exam_pass_rate_stat_m` VALUES ('202612', 'M002', 'B001', 'B001', '1', 2787, 4839, 23974.16, 39128.73, '是', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_exam_pass_rate_stat_m` VALUES ('202612', 'M003', 'M003', 'M003', '2', 2132, 4727, 14848.86, 40178.73, '2', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_exam_pass_rate_stat_m` VALUES ('202612', 'B002', 'B002', 'B002', '正常', 3986, 1527, 45898.9, 6207.19, '1', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_exam_pass_rate_stat_q
INSERT INTO `dm_hrm_exam_pass_rate_stat_q` VALUES ('202612', 'M001', 'M001', 'M002', '1', 1601, 3788, 45944.34, 11078.43, '1', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_exam_pass_rate_stat_q` VALUES ('202612', 'B001', 'M003', 'M003', '1', 4975, 3325, 24557.97, 15609.33, '2', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_exam_pass_rate_stat_q` VALUES ('202612', 'M001', 'M002', 'M001', 'NNG', 3848, 435, 16547.72, 2006.87, '1', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_exam_pass_rate_stat_y
INSERT INTO `dm_hrm_exam_pass_rate_stat_y` VALUES ('202612', 'B002', 'M001', 'M002', 'NNG', 2321, 4613, 28186.16, 7024.73, '1', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_exam_pass_rate_stat_y` VALUES ('202612', 'B002', 'M001', 'M002', '是', 2153, 4608, 4423.35, 19131.03, 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_exam_pass_rate_stat_y` VALUES ('202612', 'M003', 'M001', 'B001', '是', 2340, 89, 33706.43, 31109.07, '2', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_exam_record_detail_dtl
INSERT INTO `dm_hrm_exam_record_detail_dtl` VALUES ('M003', 'B001', 'B001', 'M003', 'M002', 'M002', 'M002', 'M001', 2576, '是', 'NNG', 40738.72, '正常', 4825, '1', '2', '2', '2026-12-21 10:30:00', 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_exam_record_detail_dtl` VALUES ('M001', 'B002', 'M002', 'M002', 'B001', 'B002', 'B002', 'B002', 3565, '2', 'NNG', 25903.26, '正常', 2751, '是', 'NNG', '正常', '2026-12-21 10:30:00', 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_exam_record_detail_dtl` VALUES ('B002', 'M002', 'M001', 'M001', 'M003', 'B002', 'B002', 'M001', 2010, '是', '2', 28938.02, '2', 3003, '2', '正常', '正常', '2026-12-21 10:30:00', 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_passport_pass_stat_m
INSERT INTO `dm_hrm_passport_pass_stat_m` VALUES ('202612', 'B002', 'NNG', 'B002', 1629, 770, 48624.28, 4872, 1574, 48118.96, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_passport_pass_stat_m` VALUES ('202612', 'B001', '是', 'M003', 4842, 1372, 11189.21, 2761, 1638, 41672.94, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_passport_pass_stat_m` VALUES ('202612', 'B002', '正常', 'M001', 1474, 1441, 43728.81, 38, 1699, 5263.69, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_passport_pass_stat_q
INSERT INTO `dm_hrm_passport_pass_stat_q` VALUES ('202612', 'M003', '2', 'M003', 399, 4058, 12067.16, 3497, 2281, 23619.41, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_passport_pass_stat_q` VALUES ('202612', 'M002', 'NNG', 'M002', 3757, 200, 41722.38, 2776, 4487, 49677.34, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_passport_pass_stat_q` VALUES ('202612', 'B001', '正常', 'M003', 1256, 1031, 6867.61, 1654, 974, 26514.44, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_passport_pass_stat_y
INSERT INTO `dm_hrm_passport_pass_stat_y` VALUES ('202612', 'M001', '是', 'B001', 300, 4149, 20519.02, 1281, 2388, 29466.09, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_passport_pass_stat_y` VALUES ('202612', 'B002', '正常', 'B001', 1987, 4639, 34465.93, 4275, 390, 17427.46, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_passport_pass_stat_y` VALUES ('202612', 'M003', '正常', 'B002', 341, 2404, 7799.53, 2015, 3140, 34809.93, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_qual_passport_status_dtl
INSERT INTO `dm_hrm_qual_passport_status_dtl` VALUES ('B002', 'M003', 'B001', '2', '正常', '商业街A区', '2026-12-21', '是', 3700, '2', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_qual_passport_status_dtl` VALUES ('M001', 'M002', 'M003', 'NNG', '2', '商业街A区', '2026-12-21', '2', 1868, '正常', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_qual_passport_status_dtl` VALUES ('M001', 'B001', 'M001', '2', '是', 'T2航站楼', '2026-12-21', '2', 2931, '是', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_trn_plan_progress_stat_m
INSERT INTO `dm_hrm_trn_plan_progress_stat_m` VALUES ('202612', 'M001', 'M002', '是', '是', 3569, 'NNG', '2', 18044.76, '1', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_trn_plan_progress_stat_m` VALUES ('202612', 'M001', 'B002', 'NNG', '正常', 1271, '2', '正常', 48558.95, '1', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_trn_plan_progress_stat_m` VALUES ('202612', 'M002', 'B002', '2', '1', 1448, '是', '是', 23592.91, '正常', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_trn_plan_progress_stat_q
INSERT INTO `dm_hrm_trn_plan_progress_stat_q` VALUES ('202612', 'M003', 'M002', '2', 'NNG', 2140, '是', '正常', 3205.86, '是', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_trn_plan_progress_stat_q` VALUES ('202612', 'B001', 'M001', '正常', '是', 1055, '是', '1', 12104.57, '是', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_trn_plan_progress_stat_q` VALUES ('202612', 'M003', 'B002', '1', 'NNG', 1026, '正常', '1', 10455.97, '1', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_trn_plan_progress_stat_y
INSERT INTO `dm_hrm_trn_plan_progress_stat_y` VALUES ('202612', 'B002', 'B002', '是', '正常', 3276, 'NNG', '2', 29673.12, '1', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_trn_plan_progress_stat_y` VALUES ('202612', 'M001', 'B001', '是', '正常', 2766, '正常', '是', 9658.07, '是', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_trn_plan_progress_stat_y` VALUES ('202612', 'M001', 'M001', '2', '是', 630, '1', '正常', 12371.37, '正常', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_hrm_trn_task_exec_detail_dtl
INSERT INTO `dm_hrm_trn_task_exec_detail_dtl` VALUES ('B001', 'M001', 'M003', 'M001', 'M003', 'M001', 'M002', 'M002', 5, 1136, 1259, '正常', '1', 'NNG', 2330, 1598, 2483, '2026-12-21 10:30:00', '2026-12-21 10:30:00', 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_trn_task_exec_detail_dtl` VALUES ('B002', 'M002', 'M002', 'B001', 'M001', 'M003', 'M002', 'M001', 1776, 3320, 132, '2', '是', '是', 511, 4400, 2905, '2026-12-21 10:30:00', '2026-12-21 10:30:00', 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_hrm_trn_task_exec_detail_dtl` VALUES ('B002', 'M002', 'M001', 'M001', 'B002', 'B001', 'B001', 'M001', 3170, 1871, 1000, '1', '是', '2', 328, 4374, 4857, '2026-12-21 10:30:00', '2026-12-21 10:30:00', 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_asset_utilize_day_dtl
INSERT INTO `dm_nbs_asset_utilize_day_dtl` VALUES ('2026-12-21', 'M003', 'M002', 'M003', 'T1航站楼', 'B002', 'T2航站楼', 'B002', 'M003', '商业街B区', 36037.9, 16663.81, 'T1航站楼', 59, 4026, 735, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_asset_utilize_day_dtl` VALUES ('2026-12-21', 'M001', 'M003', 'M001', 'T2航站楼', 'M003', 'T2航站楼', 'M001', 'M003', '商业街A区', 33930.1, 15959.16, '商业街A区', 1514, 1102, 3794, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_asset_utilize_day_dtl` VALUES ('2026-12-21', 'M001', 'M003', 'M002', '商业街A区', 'B001', 'T1航站楼', 'M003', 'B001', 'T1航站楼', 9566.63, 40503.51, 'T1航站楼', 2468, 2751, 4437, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_asset_utilize_stat_m
INSERT INTO `dm_nbs_asset_utilize_stat_m` VALUES ('NNG', 'M001', '商业街B区', 'B001', 'T2航站楼', 'M002', 'T2航站楼', 2655, 472, 31119.75, 35292.73, 27038.97, 5.82, 3513.84, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_asset_utilize_stat_m` VALUES ('NNG', 'M003', '商业街A区', 'M003', '商业街A区', 'M002', '商业街B区', 2167, 1205, 35935.83, 21319.69, 9940.82, 24062.24, 23173.26, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_asset_utilize_stat_m` VALUES ('NNG', 'B001', 'T1航站楼', 'B001', '商业街B区', 'B001', '商业街B区', 2504, 2567, 45721.53, 8167.64, 32005.06, 45677.74, 18295.02, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_lease_contract_dtl
INSERT INTO `dm_nbs_lease_contract_dtl` VALUES ('B001', 'M003', 'M002', '正常', 'T1航站楼', 'T2航站楼', 'M002', '商业街A区', '商业街A区', 'B001', 37556.66, '2026-12-21', '2026-12-21', '正常', 4049, '2', 28133.2, '1', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_lease_contract_dtl` VALUES ('M001', 'M001', 'M003', 'NNG', '商业街A区', 'T1航站楼', 'M003', 'T1航站楼', 'T2航站楼', 'M003', 10901.14, '2026-12-21', '2026-12-21', '是', 2149, '2', 274.93, '正常', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_lease_contract_dtl` VALUES ('M001', 'B002', 'M002', '正常', 'T2航站楼', 'T2航站楼', 'M003', 'T2航站楼', 'T2航站楼', 'M003', 19010.09, '2026-12-21', '2026-12-21', '是', 2732, '2', 8717.03, '1', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_lease_contract_stat_m
INSERT INTO `dm_nbs_lease_contract_stat_m` VALUES ('202612', 'M002', 'T2航站楼', 'B002', '商业街A区', '1', 972, '正常', '是', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_lease_contract_stat_m` VALUES ('202612', 'M003', '商业街A区', 'M002', 'T2航站楼', '2', 3552, 'NNG', '2', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_lease_contract_stat_m` VALUES ('202612', 'M003', '商业街A区', 'M002', 'T1航站楼', '是', 4895, '2', 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_lease_income_stat_m
INSERT INTO `dm_nbs_lease_income_stat_m` VALUES ('B001', '202612', '正常', 'M003', 'M001', '商业街A区', 23362.19, 4353, 'NNG', 'NNG', '是', '2', '1', 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_lease_income_stat_m` VALUES ('M001', '202612', 'NNG', 'B002', 'M003', 'T2航站楼', 40230.69, 4879, 'NNG', '1', '正常', 'NNG', '1', 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_lease_income_stat_m` VALUES ('M001', '202612', '是', 'M003', 'B001', 'T2航站楼', 32037.86, 2945, '1', 'NNG', '是', '是', '是', '2', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_member_active_stat_d
INSERT INTO `dm_nbs_member_active_stat_d` VALUES ('2026-12-21', 'NNG', 657, 4365, 2506, 44442.39, 33302.63, 4361, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_member_active_stat_d` VALUES ('2026-12-21', 'NNG', 328, 1752, 2296, 28029.92, 11199.21, 2088, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_member_active_stat_d` VALUES ('2026-12-21', 'NNG', 837, 261, 338, 35873.56, 14751.75, 2520, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_member_active_stat_m
INSERT INTO `dm_nbs_member_active_stat_m` VALUES ('NNG', 'NNG', 3955, 1833, 3282, 32063.68, 1199.62, 2568, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_member_active_stat_m` VALUES ('NNG', 'NNG', 694, 2215, 1470, 26213.27, 16512.75, 2463, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_member_active_stat_m` VALUES ('NNG', 'NNG', 4696, 2328, 2317, 23625.25, 42772.02, 491, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_member_active_stat_q
INSERT INTO `dm_nbs_member_active_stat_q` VALUES ('NNG', 'NNG', 1167, 4440, 2259, 27145.77, 35572.64, 3875, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_member_active_stat_q` VALUES ('NNG', 'NNG', 1495, 2560, 2840, 37870.2, 44839.27, 1621, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_member_active_stat_q` VALUES ('NNG', 'NNG', 4809, 4156, 3252, 29122.36, 36149.64, 1353, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_member_active_stat_y
INSERT INTO `dm_nbs_member_active_stat_y` VALUES ('NNG', 'NNG', 3183, 2182, 3057, 25574.88, 18315.63, 3676, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_member_active_stat_y` VALUES ('NNG', 'NNG', 169, 4494, 4465, 10780.47, 23043.21, 4338, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_member_active_stat_y` VALUES ('NNG', 'NNG', 2289, 4044, 4278, 45466.7, 8618.38, 4567, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_open_merchant_stat_d
INSERT INTO `dm_nbs_open_merchant_stat_d` VALUES ('2026-12-21', 'B001', '商业街A区', 'M002', 'T2航站楼', 'B002', '商业街B区', '2', 2138, 2274, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_open_merchant_stat_d` VALUES ('2026-12-21', 'M002', '商业街B区', 'M002', '商业街B区', 'B002', 'T1航站楼', '正常', 4085, 1824, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_open_merchant_stat_d` VALUES ('2026-12-21', 'M002', '商业街B区', 'M002', 'T2航站楼', 'M001', 'T2航站楼', '2', 4870, 2842, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_open_merchant_stat_m
INSERT INTO `dm_nbs_open_merchant_stat_m` VALUES ('202612', 'B001', 'T2航站楼', 'B001', 'T1航站楼', 'B002', '商业街B区', 'NNG', 331, 4830, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_open_merchant_stat_m` VALUES ('202612', 'M001', 'T2航站楼', 'M002', 'T2航站楼', 'M002', '商业街B区', '1', 3154, 1795, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_open_merchant_stat_m` VALUES ('202612', 'M002', '商业街B区', 'B001', 'T2航站楼', 'B001', 'T2航站楼', '2', 4415, 2405, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_open_merchant_stat_q
INSERT INTO `dm_nbs_open_merchant_stat_q` VALUES ('NNG', 'B001', 'T1航站楼', 'M003', 'T2航站楼', 'B001', '商业街A区', '是', 4713, 712, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_open_merchant_stat_q` VALUES ('NNG', 'M001', '商业街A区', 'M001', '商业街B区', 'M003', '商业街B区', '正常', 4620, 3325, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_open_merchant_stat_q` VALUES ('NNG', 'M003', 'T2航站楼', 'M001', 'T1航站楼', 'B002', 'T1航站楼', 'NNG', 578, 4951, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_open_merchant_stat_y
INSERT INTO `dm_nbs_open_merchant_stat_y` VALUES ('NNG', 'M003', 'T2航站楼', 'M003', 'T2航站楼', 'M001', '商业街B区', '2', 926, 3824, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_open_merchant_stat_y` VALUES ('NNG', 'B001', '商业街A区', 'B002', '商业街B区', 'M002', '商业街A区', 'NNG', 1150, 2900, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_open_merchant_stat_y` VALUES ('NNG', 'M001', '商业街A区', 'B002', '商业街A区', 'B001', '商业街B区', '2', 4716, 3394, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_rent_collect_stat_m
INSERT INTO `dm_nbs_rent_collect_stat_m` VALUES ('B002', 'M003', '1', 'B001', '商业街A区', '202612', 291, 43924.14, 35539.6, 7894.02, 28598.45, 9324.19, 31453.94, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_rent_collect_stat_m` VALUES ('B001', 'M003', '1', 'B001', 'T1航站楼', '202612', 551, 19215.5, 24217.93, 28947.11, 17402.43, 30737.98, 31291.69, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_rent_collect_stat_m` VALUES ('B002', 'M002', '2', 'M001', 'T2航站楼', '202612', 1034, 30956.45, 35029.39, 8873.0, 32171.86, 24147.13, 36235.04, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_rent_sale_stat_m
INSERT INTO `dm_nbs_rent_sale_stat_m` VALUES ('202612', 'M002', 'B001', 'M003', 'M002', 5266.33, 45441.01, 38060.65, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_rent_sale_stat_m` VALUES ('202612', 'B002', 'M002', 'B001', 'B002', 8963.26, 20826.11, 23585.0, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_rent_sale_stat_m` VALUES ('202612', 'B001', 'M001', 'M003', 'B002', 39290.59, 1935.63, 40265.34, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_rent_sale_stat_q
INSERT INTO `dm_nbs_rent_sale_stat_q` VALUES ('NNG', 'M002', 'M002', 'M001', 'M001', 41263.63, 36459.05, 41000.6, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_rent_sale_stat_q` VALUES ('NNG', 'M001', 'M001', 'M003', 'B001', 3592.35, 6868.65, 35642.19, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_rent_sale_stat_q` VALUES ('NNG', 'M003', 'M002', 'B001', 'B001', 24108.46, 3107.8, 42278.71, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_rent_sale_stat_y
INSERT INTO `dm_nbs_rent_sale_stat_y` VALUES ('NNG', 'B001', 'M001', 'B002', 'M003', 234.31, 7495.85, 1763.23, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_rent_sale_stat_y` VALUES ('NNG', 'M001', 'B002', 'M001', 'B002', 17195.74, 19967.16, 30384.11, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_rent_sale_stat_y` VALUES ('NNG', 'M003', 'B002', 'B001', 'B002', 13654.07, 39949.48, 34356.56, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_store_biz_day_dtl
INSERT INTO `dm_nbs_store_biz_day_dtl` VALUES ('M001', 'B002', '2026-12-21', 'T1航站楼', 'T1航站楼', 1342.27, 2395, 48056.49, 49890.93, 31780.25, 6906.52, '1', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_store_biz_day_dtl` VALUES ('M002', 'M003', '2026-12-21', '商业街B区', '商业街B区', 23056.62, 3463, 35714.12, 6489.05, 5000.6, 43321.57, '1', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_store_biz_day_dtl` VALUES ('B002', 'B002', '2026-12-21', 'T1航站楼', 'T1航站楼', 20012.82, 1924, 22218.1, 3978.34, 13435.91, 22111.95, 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_store_biz_stat_m
INSERT INTO `dm_nbs_store_biz_stat_m` VALUES ('B002', 'M003', 'NNG', 'T1航站楼', '商业街A区', 3853.92, 2155, 2697, 15161.63, 45376.9, 27535.26, 37520.65, 27400.95, '正常', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_store_biz_stat_m` VALUES ('B002', 'M003', 'NNG', 'T2航站楼', '商业街A区', 36108.96, 3222, 42, 34911.72, 49258.86, 29616.6, 15453.16, 6582.99, 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_store_biz_stat_m` VALUES ('M003', 'M001', 'NNG', 'T2航站楼', '商业街B区', 46340.98, 1495, 2447, 44476.02, 48174.96, 24434.39, 46244.91, 26635.94, '1', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_nbs_tax_entity_period_stat_m
INSERT INTO `dm_nbs_tax_entity_period_stat_m` VALUES ('是', '202612', 'M001', '正常', 3856, 26389.9, 37572.81, 36309.15, 8680.98, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_tax_entity_period_stat_m` VALUES ('2', '202612', 'M002', '是', 571, 44620.79, 12716.52, 2400.46, 25841.34, 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_nbs_tax_entity_period_stat_m` VALUES ('正常', '202612', 'M003', '正常', 1070, 16850.84, 29233.49, 46048.86, 25792.65, 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_tt_study_stat_task_dtl
INSERT INTO `dm_tt_study_stat_task_dtl` VALUES ('M001', '正常', '2026-12-21 10:30:00', '正常', '2026-12-21 10:30:00', 4980, 'M001', 'M003', '2026-12-21 10:30:00', '2026-12-21 10:30:00', '是', '2', '1', '是', 'NNG', 'NNG', '是', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_tt_study_stat_task_dtl` VALUES ('B002', '是', '2026-12-21 10:30:00', '是', '2026-12-21 10:30:00', 3321, 'M002', 'B001', '2026-12-21 10:30:00', '2026-12-21 10:30:00', '2', '是', '是', 'NNG', 'NNG', '2', '是', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_tt_study_stat_task_dtl` VALUES ('M002', 'NNG', '2026-12-21 10:30:00', '是', '2026-12-21 10:30:00', 2734, 'M001', 'M001', '2026-12-21 10:30:00', '2026-12-21 10:30:00', '2', '是', '2', '2', '1', 'NNG', '是', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_tt_train_plan_dtl
INSERT INTO `dm_tt_train_plan_dtl` VALUES ('B002', 'NNG', '2026-12-21 10:30:00', '1', '2026-12-21 10:30:00', 2092, '商业街B区', '是', '2', '2', '1', '是', '是', '2026-12-21 10:30:00', 'B001', 'M001', 'B002', '2', '正常', '正常', 'NNG', '是', '2026-12-21 10:30:00', '2026-12-21 10:30:00', '1', '1', 'M002', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_tt_train_plan_dtl` VALUES ('M003', '是', '2026-12-21 10:30:00', '是', '2026-12-21 10:30:00', 3826, 'T2航站楼', '是', 'NNG', '1', '正常', '1', 'NNG', '2026-12-21 10:30:00', 'M002', 'B001', 'M002', 'NNG', 'NNG', '正常', '是', '正常', '2026-12-21 10:30:00', '2026-12-21 10:30:00', '2', '1', 'M003', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_tt_train_plan_dtl` VALUES ('M002', 'NNG', '2026-12-21 10:30:00', '1', '2026-12-21 10:30:00', 1651, 'T1航站楼', '是', '正常', 'NNG', 'NNG', '正常', '1', '2026-12-21 10:30:00', 'M002', 'M003', 'B002', '2', '是', 'NNG', 'NNG', 'NNG', '2026-12-21 10:30:00', '2026-12-21 10:30:00', '1', '2', 'B002', 'NNG', '2026-12-21 10:30:00', '2026-12-21');

-- dm_tt_train_task_dtl
INSERT INTO `dm_tt_train_task_dtl` VALUES ('M003', '正常', '2026-12-21 10:30:00', '2', '2026-12-21 10:30:00', 724, '商业街A区', '1', '是', '正常', 'B002', 'M003', 'M002', 'B002', '2026-12-21', '2026-12-21', '1', '2', 'NNG', 'NNG', '正常', '1', 'NNG', '是', '是', 'NNG', '2026-12-21 10:30:00', 'NNG', '1', '是', 'M001', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_tt_train_task_dtl` VALUES ('B001', '是', '2026-12-21 10:30:00', '2', '2026-12-21 10:30:00', 1211, 'T1航站楼', '是', '2', '1', 'B001', 'M002', 'M001', 'M002', '2026-12-21', '2026-12-21', '正常', '1', '1', '正常', 'NNG', '是', '是', '正常', '正常', '2', '2026-12-21 10:30:00', '1', '1', 'NNG', 'B001', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
INSERT INTO `dm_tt_train_task_dtl` VALUES ('M003', '正常', '2026-12-21 10:30:00', '1', '2026-12-21 10:30:00', 2040, '商业街B区', '2', '2', '正常', 'M003', 'M002', 'M003', 'M001', '2026-12-21', '2026-12-21', '是', 'NNG', '正常', '1', 'NNG', 'NNG', '正常', '正常', '2', '2', '2026-12-21 10:30:00', '是', '正常', 'NNG', 'M001', 'NNG', '2026-12-21 10:30:00', '2026-12-21');
