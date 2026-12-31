-- ============================================================
-- 07 - Excel 导入校验快照、股票/基金调库流水审批快照、临时码替换日志
-- MySQL version: 8.0.33 | Charset: utf8mb4
-- 说明：补齐 11 张之前完全未建测试数据的业务表
-- 幂等策略：按 E2E_ 前缀与 980000+ 专属 ID 执行 DELETE（严禁 TRUNCATE）
-- ============================================================

USE `znty_rrs`;
SET NAMES utf8mb4;

DELETE FROM `sys_imp_tmp_chk_detl` WHERE `id` BETWEEN 987001 AND 987099;
DELETE FROM `sys_imp_tmp_detl` WHERE `id` BETWEEN 987001 AND 987099;
DELETE FROM `sys_imp_tmp` WHERE `id` BETWEEN 987001 AND 987099;
DELETE FROM `ip_adjust_stock_snapshot` WHERE `id` BETWEEN 984401 AND 984499;
DELETE FROM `ip_adjust_step_stock` WHERE `id` BETWEEN 984401 AND 984499;
DELETE FROM `ip_adjust_log_stock` WHERE `id` BETWEEN 984001 AND 984099;
DELETE FROM `ip_adjust_fund_snapshot` WHERE `id` BETWEEN 985401 AND 985499;
DELETE FROM `ip_adjust_step_fund` WHERE `id` BETWEEN 985401 AND 985499;
DELETE FROM `ip_adjust_log_fund` WHERE `id` BETWEEN 985001 AND 985099;
DELETE FROM `rrs_temp_security_code_update_log` WHERE `id` BETWEEN 987101 AND 987199;
DELETE FROM `rrs_temp_fund_code_update_log` WHERE `id` BETWEEN 987201 AND 987299;

-- Excel 导入批次：chk_rslt=0/1/2、save_rslt=0/1/3
INSERT INTO `sys_imp_tmp` (`id`, `imp_id`, `biz_type`, `template_code`, `file_name`, `file_size`, `total_count`, `pass_count`, `fail_count`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `opter_name`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987001, 'E2E_IMP_001', 'bond_pool_import', 'BOND_POOL_IMP', '[E2E]债券导入待提交.xlsx', 10240, 2, 1, 1, '2', '[E2E]1通过1阻断(重复调入)', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', '管理员', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987002, 'E2E_IMP_002', 'bond_pool_import', 'BOND_POOL_IMP', '[E2E]债券导入已提交.xlsx', 10240, 1, 1, 0, '1', '[E2E]全部通过', '1', '提交成功', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', '管理员', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987003, 'E2E_IMP_003', 'fund_pool_clear', 'FUND_CLEAR_IMP', '[E2E]基金清空已取消.xlsx', 8192, 1, 0, 1, '0', '[E2E]未校验', '3', '已取消', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', '管理员', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- Excel 导入明细：chk_rslt=1/2/3、save_rslt=0/1/3
INSERT INTO `sys_imp_tmp_detl` (`id`, `imp_detl_id`, `imp_id`, `row_no`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `fld001`, `fld002`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987001, 'E2E_IMPD_001', 'E2E_IMP_001', 1, '1', '校验通过', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_M_LE1_1.IB', '一级库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987002, 'E2E_IMPD_002', 'E2E_IMP_001', 2, '2', '重复调入（阻断）', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_ST_DELIST.IB', '一级库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987003, 'E2E_IMPD_003', 'E2E_IMP_002', 1, '1', '校验通过', '1', '成功', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_M_GT5_1.IB', '一级库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987004, 'E2E_IMPD_004', 'E2E_IMP_003', 1, '3', '预检失败：缺基金类型', '3', '跳过', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_FND01.SH', '母公司基础基金池', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- Excel 校验快照：item_tag 全 5 种 (manual/linkage/mutex/related/clear)
INSERT INTO `sys_imp_tmp_chk_detl` (`id`, `imp_tmp_id`, `check_version`, `source_item_id`, `source_row_no`, `adjust_group_key`, `sort_no`, `object_code`, `object_name`, `target_pool_id`, `adjust_mode`, `item_tag`, `can_adjust`, `flow_primary`, `flow_pending`, `chk_dscr`, `memo`, `crte_time`, `updt_time`) VALUES
(987001, 987001, '20261230100000001', 987001, 1, 'E2E_GRP_1', 1, 'E2E_M_LE1_1.IB', '[E2E]手工项', 2, '调入', 'manual', 1, 1, 0, '通过', '[E2E]manual', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987002, 987001, '20261230100000001', 987001, 1, 'E2E_GRP_1', 2, 'E2E_M_LE1_1.IB', '[E2E]联动项', 3, '调入', 'linkage', 1, 0, 0, '通过', '[E2E]linkage', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987003, 987001, '20261230100000001', 987002, 2, 'E2E_GRP_2', 1, 'E2E_ST_DELIST.IB', '[E2E]互斥项', 2, '调出', 'mutex', 0, 1, 0, '重复调入', '[E2E]mutex阻断', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987004, 987002, '20261230100500001', 987003, 1, 'E2E_GRP_3', 1, 'E2E_M_GT5_1.IB', '[E2E]关联项', 2, '调入', 'related', 1, 1, 0, '通过', '[E2E]related', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987005, 987003, '20261230101000001', 987004, 1, 'E2E_GRP_4', 1, 'E2E_FND01.SH', '[E2E]清空项', 145, '调出', 'clear', 0, 1, 0, '预检失败', '[E2E]clear', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- 股票调库流水
INSERT INTO `ip_adjust_log_stock` (`id`, `stock_code`, `stock_name`, `stock_short_name`, `security_type`, `industry_code`, `industry_name`, `latest_rating`, `previous_rating`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(984001, 'E2E_STK01.SH', '[E2E]A股软件buy', 'E2E软件A', 'a_share', 'I65', '软件和信息技术服务业', 'buy', 'overweight', '手工调整', '调入', 'E2E_SB_001', 106, '基础库', 'stock', 115, 'stock:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]基础库入池', 'ok', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(984002, 'E2E_STK02.SZ', '[E2E]A股医药overweight', 'E2E医药A', 'a_share', 'C27', '医药制造业', 'overweight', 'buy', '手工调整', '调入', 'E2E_SB_002', 109, '核心库', 'stock', 115, 'stock:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]核心库30天冻结', 'ok', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(984006, 'E2E_STK03.SH', '[E2E]A股金融neutral', 'E2E金融A', 'a_share', 'J66', '金融业', 'neutral', 'neutral', '手工调整', '调入', 'E2E_SB_006', 106, '基础库', 'stock', 115, 'stock:normal-inbound', 'normalInbound', '00', '1', '管理员', '[E2E]股票00在途', 'pending', DATE_SUB(NOW(), INTERVAL 1 DAY), NULL, NULL, 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- 股票审批步骤
INSERT INTO `ip_adjust_step_stock` (`id`, `adjust_log_id`, `adjust_batch_no`, `flow_node_id`, `node_code`, `node_label`, `node_type`, `approval_strategy`, `sort_order`, `step_status`, `handler_id`, `handler_name`, `process_action`, `process_comment`, `start_time`, `process_time`, `crte_time`, `updt_time`) VALUES
(984401, 984001, 'E2E_SB_001', 11502, 'n102', '发起', 'approval', 'initiator', 1, 'submit', '1', '管理员', 'submit', '[E2E]提交', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(984402, 984006, 'E2E_SB_006', 11503, 'n103', '复核', 'approval', 'preempt', 2, 'pending', '2', '研究员1', NULL, '[E2E]待审', DATE_SUB(NOW(), INTERVAL 1 DAY), NULL, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- 股票调库快照
INSERT INTO `ip_adjust_stock_snapshot` (`id`, `adjust_log_id`, `submitter_id`, `submit_time`, `stock_code`, `stock_name`, `stock_short_name`, `industry_code`, `industry_name`, `security_type`, `security_status`, `market_code`, `currency_code`, `latest_rating`, `previous_rating`, `data_date`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(984401, 984001, '1', DATE_SUB(NOW(), INTERVAL 5 DAY), 'E2E_STK01.SH', '[E2E]A股软件buy', 'E2E软件A', 'I65', '软件和信息技术服务业', 'a_share', 'L', 'SSE', 'CNY', 'buy', 'overweight', CURDATE(), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY));

-- 基金调库流水（含128清空直通流程）
INSERT INTO `ip_adjust_log_fund` (`id`, `fund_code`, `fund_name`, `fund_short_name`, `security_type`, `fund_score`, `fund_investment_type`, `need_risk_leader_approval`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(985001, 'E2E_FND01.SH', '[E2E]ETF基金正常', 'E2E-ETF', 'etf_fund', 88.5, 'stock', 0, '手工调整', '调入', 'E2E_FB_001', 145, '母公司基础基金池', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]基金基础池入池', 'ok', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(985006, 'E2E_FND03.OF', '[E2E]开放式基金', 'E2E-开放', 'open_fund', 81, 'money_market', 1, 'Excel清空', '调出', 'E2E_FB_006', 145, '母公司基础基金池', 'fund', 128, 'fund:no-approval', 'normalOutbound', '00', '1', '管理员', '[E2E]基金清空直通流程128', 'pending', DATE_SUB(NOW(), INTERVAL 1 DAY), NULL, NULL, 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- 基金审批步骤
INSERT INTO `ip_adjust_step_fund` (`id`, `adjust_log_id`, `adjust_batch_no`, `flow_node_id`, `node_code`, `node_label`, `node_type`, `approval_strategy`, `sort_order`, `step_status`, `handler_id`, `handler_name`, `process_action`, `process_comment`, `start_time`, `process_time`, `crte_time`, `updt_time`) VALUES
(985401, 985001, 'E2E_FB_001', 12102, 'n102', '发起', 'approval', 'initiator', 1, 'submit', '1', '管理员', 'submit', '[E2E]提交', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(985402, 985006, 'E2E_FB_006', 12802, 'n102', '风控审批', 'approval', 'preempt', 2, 'pending', '2', '研究员1', NULL, '[E2E]待风控总监审批', DATE_SUB(NOW(), INTERVAL 1 DAY), NULL, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- 基金调库快照
INSERT INTO `ip_adjust_fund_snapshot` (`id`, `adjust_log_id`, `submitter_id`, `submit_time`, `fund_code`, `fund_name`, `fund_short_name`, `security_type`, `security_status`, `market_code`, `currency_code`, `latest_nav`, `data_date`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(985401, 985001, '1', DATE_SUB(NOW(), INTERVAL 5 DAY), 'E2E_FND01.SH', '[E2E]ETF基金正常', 'E2E-ETF', 'etf_fund', 'L', 'SSE', 'CNY', 1.25, CURDATE(), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY));

-- 临时债券替换日志（任务11近14天转正重复导出）
INSERT INTO `rrs_temp_security_code_update_log` (`id`, `temp_security_name`, `temp_security_code`, `temp_security_market`, `temp_security_type`, `security_name`, `security_code`, `security_market`, `security_type`, `replace_table_name`, `replace_record_id`, `replace_status`, `replace_time`, `crte_time`) VALUES
(987101, '[E2E]临时券已更新', 'E2E_TMP_UPD', 'NIB', 'mtn', '[E2E]矩阵-GT5-1档', 'E2E_M_GT5_1.IB', 'NIB', 'mtn', 'ip_pool_status', 981016, 'success', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- 临时基金替换日志
INSERT INTO `rrs_temp_fund_code_update_log` (`id`, `temp_code_id`, `temp_fund_code`, `temp_fund_short_name`, `temp_market_code`, `temp_security_type`, `fund_code`, `fund_name`, `fund_short_name`, `market_code`, `security_type`, `replace_table_name`, `replace_record_id`, `replace_status`, `replace_time`, `operator_id`, `crte_time`, `updt_time`) VALUES
(987201, 985102, 'E2E_TFND02', '[E2E]临基已更新', 'SSE', 'etf_fund', 'E2E_FND01.SH', '[E2E]ETF基金正常', 'E2E-ETF', 'SSE', 'etf_fund', 'ip_pool_status_fund', 985301, 'success', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- ==== 关联修复段07 ====
-- 修复缺陷#2：补齐 ip_pool_status_stock 984303~984305 引用的 984003~984005 + 驳回/撤回样本
INSERT INTO `ip_adjust_log_stock` (`id`, `stock_code`, `stock_name`, `stock_short_name`, `security_type`, `industry_code`, `industry_name`, `latest_rating`, `previous_rating`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(984003, 'E2E_STK01.SH', '[E2E]A股软件buy', 'E2E软件A', 'a_share', 'I65', '软件和信息技术服务业', 'buy', 'buy', '手工调整', '调入', 'E2E_SB_003', 123, '兴业安保优选股票池', 'stock_product', 115, 'stock:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]满容占1/2', 'ok', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(984004, 'E2E_STK02.SZ', '[E2E]A股医药overweight', 'E2E医药A', 'a_share', 'C27', '医药制造业', 'overweight', 'buy', '手工调整', '调入', 'E2E_SB_004', 123, '兴业安保优选股票池', 'stock_product', 115, 'stock:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]满容占2/2', 'ok', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(984005, 'E2E_STK07.HK', '[E2E]H股软件buy', 'E2EH股软件', 'h_share', 'I65', '软件和信息技术服务业', 'buy', 'buy', '手工调整', '调入', 'E2E_SB_005', 141, '港股基础库', 'stock', 115, 'stock:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]港股在池', 'ok', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(984007, 'E2E_STK04.SZ', '[E2E]A股制造underweight', 'E2E制造A', 'a_share', 'C35', '制造业', 'underweight', 'neutral', '手工调整', '调入', 'E2E_SB_007', 106, '基础库', 'stock', 115, 'stock:normal-inbound', 'normalInbound', '21', '1', '管理员', '[E2E]股票审批驳回21', 'reject', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), NULL, 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(984008, 'E2E_STK08.HK', '[E2E]港股neutral', 'E2E港股中性', 'hk_share', 'C35', '制造业', 'neutral', 'neutral', '手工调整', '调入', 'E2E_SB_008', 142, '港股核心库', 'stock', 115, 'stock:normal-inbound', 'normalInbound', '99', '1', '管理员', '[E2E]股票已撤回99', 'revoke', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), NULL, 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY));

-- 修复缺陷#3：补齐 ip_pool_status_fund 985302~985305 引用的 985002~985005 + 驳回/撤回样本
INSERT INTO `ip_adjust_log_fund` (`id`, `fund_code`, `fund_name`, `fund_short_name`, `security_type`, `fund_score`, `fund_investment_type`, `need_risk_leader_approval`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(985002, 'E2E_FND02.SZ', '[E2E]LOF基金正常', 'E2E-LOF', 'lof_fund', 82.0, 'equity_hybrid', 0, '手工调整', '调入', 'E2E_FB_002', 146, '母公司核心基金池', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]核心基金池30天冻结+限仓', 'ok', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(985003, 'E2E_TFND01', '[E2E]临基待转正', 'E2E-临基', 'etf_fund', 80.0, 'money_market', 1, '手工调整', '调入', 'E2E_FB_003', 145, '母公司基础基金池', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]任务21在池待替换', 'ok', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(985004, 'E2E_FND04.SH', '[E2E]封闭式基金', 'E2E-封闭', 'closed_fund', 76.0, 'bond_hybrid', 0, '手工调整', '调入', 'E2E_FB_004', 151, '沪深300ETF发起式联接基础基金库', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]满容占1/2 & bond_hybrid', 'ok', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(985005, 'E2E_FND05.OF', '[E2E]QDII基金', 'E2E-QDII', 'qdii_fund', 79.0, 'other', 1, '手工调整', '调入', 'E2E_FB_005', 151, '沪深300ETF发起式联接基础基金库', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]满容占2/2 & other', 'ok', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(985007, 'E2E_FND02.SZ', '[E2E]LOF基金正常', 'E2E-LOF', 'lof_fund', 82.0, 'equity_hybrid', 0, '手工调整', '调出', 'E2E_FB_007', 145, '母公司基础基金池', 'fund', 122, 'fund:normal-outbound', 'normalOutbound', '21', '1', '管理员', '[E2E]基金审批驳回21', 'reject', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), NULL, 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(985008, 'E2E_FND01.SH', '[E2E]ETF基金正常', 'E2E-ETF', 'etf_fund', 88.5, 'stock', 0, '手工调整', '调出', 'E2E_FB_008', 145, '母公司基础基金池', 'fund', 122, 'fund:normal-outbound', 'normalOutbound', '99', '1', '管理员', '[E2E]基金已撤回99', 'revoke', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), NULL, 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY));

-- 补齐 Excel 提交失败批次 save_rslt='2' + 真实 option_json / result_json 结构
INSERT INTO `sys_imp_tmp` (`id`, `imp_id`, `biz_type`, `template_code`, `file_name`, `file_size`, `option_json`, `total_count`, `pass_count`, `fail_count`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `opter_name`, `result_json`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987004, 'E2E_IMP_004', 'bond_pool_import', 'BOND_POOL_IMP', '[E2E]债券导入提交失败.xlsx', 10240, '{"poolId":2,"adjustMode":"调入","ignoreWarning":true}', 1, 0, 1, '2', '[E2E]存在阻断失败(在途流程)', '2', '提交失败', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', '管理员', '{"submitted":false,"blockingReasons":["在途流程"]}', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- ==== 终版补齐段07 ====
-- 补齐股票与基金 adjust_type 多样性 (Excel导入 / Excel清空 / 手动批量调整 / 联动调整 / 互斥调整)
INSERT INTO `ip_adjust_log_stock` (`id`, `stock_code`, `stock_name`, `stock_short_name`, `security_type`, `industry_code`, `industry_name`, `latest_rating`, `previous_rating`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(984011, 'E2E_STK01.SH', '[E2E]A股软件buy', 'E2E软件A', 'a_share', 'I65', '软件和信息技术服务业', 'buy', 'buy', 'Excel导入', '调入', 'E2E_SB_011', 106, '基础库', 'stock', 115, 'stock:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]股票Excel导入', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(984012, 'E2E_STK02.SZ', '[E2E]A股医药overweight', 'E2E医药A', 'a_share', 'C27', '医药制造业', 'overweight', 'buy', 'Excel清空', '调出', 'E2E_SB_012', 106, '基础库', 'stock', 127, 'stock:no-approval', 'normalOutbound', '20', '1', '管理员', '[E2E]股票Excel清空直通127', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(984013, 'E2E_STK03.SH', '[E2E]A股金融neutral', 'E2E金融A', 'a_share', 'J66', '金融业', 'neutral', 'neutral', '手动批量调整', '调入', 'E2E_SB_013', 106, '基础库', 'stock', 119, 'stock:batch-inbound', 'batchInbound', '20', '1', '管理员', '[E2E]股票手动批量', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(984014, 'E2E_STK01.SH', '[E2E]A股软件buy', 'E2E软件A', 'a_share', 'I65', '软件和信息技术服务业', 'buy', 'buy', '联动调整', '调入', 'E2E_SB_014', 107, '重点库', 'stock', 115, 'stock:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]股票联动', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(984015, 'E2E_STK02.SZ', '[E2E]A股医药overweight', 'E2E医药A', 'a_share', 'C27', '医药制造业', 'overweight', 'buy', '互斥调整', '调出', 'E2E_SB_015', 108, '限制类股票库', 'stock', 116, 'stock:normal-outbound', 'normalOutbound', '20', '1', '管理员', '[E2E]股票互斥', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY));

INSERT INTO `ip_adjust_log_fund` (`id`, `fund_code`, `fund_name`, `fund_short_name`, `security_type`, `fund_score`, `fund_investment_type`, `need_risk_leader_approval`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(985011, 'E2E_FND01.SH', '[E2E]ETF基金正常', 'E2E-ETF', 'etf_fund', 88.5, 'stock', 0, 'Excel导入', '调入', 'E2E_FB_011', 145, '母公司基础基金池', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]基金Excel导入', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(985012, 'E2E_FND02.SZ', '[E2E]LOF基金正常', 'E2E-LOF', 'lof_fund', 82.0, 'equity_hybrid', 0, '手动批量调整', '调入', 'E2E_FB_012', 145, '母公司基础基金池', 'fund', 125, 'fund:batch-inbound', 'batchInbound', '20', '1', '管理员', '[E2E]基金手动批量', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(985013, 'E2E_FND01.SH', '[E2E]ETF基金正常', 'E2E-ETF', 'etf_fund', 88.5, 'stock', 0, '联动调整', '调入', 'E2E_FB_013', 146, '母公司核心基金池', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]基金联动', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(985014, 'E2E_FND02.SZ', '[E2E]LOF基金正常', 'E2E-LOF', 'lof_fund', 82.0, 'equity_hybrid', 0, '互斥调整', '调出', 'E2E_FB_014', 158, '量化和指数产品禁止库控制2000', 'fund', 122, 'fund:normal-outbound', 'normalOutbound', '20', '1', '管理员', '[E2E]基金互斥', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY));

-- ==== 开关与报错补齐段07 ====
INSERT INTO `ip_adjust_log_stock` (`id`, `stock_code`, `stock_name`, `stock_short_name`, `security_type`, `industry_code`, `industry_name`, `latest_rating`, `previous_rating`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(984016, 'E2E_STK03.SH', '[E2E]A股金融neutral', 'E2E金融A', 'a_share', 'J66', '金融业', 'neutral', 'neutral', '手工调整', '调入', 'E2E_SB_016', 109, '核心库', 'stock', 115, 'stock:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]股票冻结缺entry_time', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), NULL, 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY));

-- ==== 临时码补齐07 ====
INSERT INTO `ip_adjust_log_fund` (`id`, `fund_code`, `fund_name`, `fund_short_name`, `security_type`, `fund_score`, `fund_investment_type`, `need_risk_leader_approval`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(985015, 'E2E_TFND_PND', '[E2E]临基在途00', 'E2E-临在途', 'etf_fund', 80.0, 'stock', 0, '手工调整', '调入', 'E2E_FB_015', 145, '母公司基础基金池', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '00', '1', '管理员', '[E2E]临基在途00待替换', 'pending', DATE_SUB(NOW(), INTERVAL 1 DAY), NULL, NULL, 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(985016, 'E2E_TFND_MTX', '[E2E]临基互斥冲突', 'E2E-临互斥', 'open_fund', 80.0, 'other', 0, '手工调整', '调入', 'E2E_FB_016', 145, '母公司基础基金池', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]临基在145基础池', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(985017, 'E2E_TFND_MTX', '[E2E]临基互斥冲突', 'E2E-临互斥', 'open_fund', 80.0, 'other', 0, '手工调整', '调入', 'E2E_FB_017', 158, '量化和指数产品禁止库控制2000', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]临基同时在158互斥池', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY));

-- ==== CRMW专项补齐07 ====
INSERT INTO `sys_imp_tmp` (`id`, `imp_id`, `biz_type`, `template_code`, `file_name`, `file_size`, `option_json`, `total_count`, `pass_count`, `fail_count`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `opter_name`, `result_json`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987005, 'E2E_IMP_CRMW', 'crmw_pool_import', 'CRMW_POOL_IMP', '[E2E]CRMW导入重复与ABS冲突.xlsx', 10240, '{"poolId":18,"adjustMode":"调入"}', 2, 0, 2, '2', '[E2E]Excel内同凭证标的重复+ABS主体不一致', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', '管理员', '{"submitted":false,"blockingReasons":["Excel 内相同 CRMW 代码、证券代码与子池重复","同一 ABS 在同批申请中选择了不同主体"]}', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

INSERT INTO `sys_imp_tmp_detl` (`id`, `imp_detl_id`, `imp_id`, `row_no`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `fld001`, `fld002`, `fld003`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987005, 'E2E_IMPD_C1', 'E2E_IMP_CRMW', 1, '2', 'Excel 内相同 CRMW 代码、证券代码与子池重复', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_CRMW_OK.IB', 'E2E_M_T13_3.IB', 'CRMW库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987006, 'E2E_IMPD_C2', 'E2E_IMP_CRMW', 2, '2', '同一 ABS 在同批申请中选择了不同主体', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_CRMW_OK.IB', 'E2E_ABS_OK.IB', 'CRMW库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- ==== 担保债专项补齐07 ====
-- Excel 导入担保债校验样本：未选担保人 / 担保人不属于当前证券 / 非ABS填自选权益人 / ABS担保债双独立选择
INSERT INTO `sys_imp_tmp` (`id`, `imp_id`, `biz_type`, `template_code`, `file_name`, `file_size`, `option_json`, `total_count`, `pass_count`, `fail_count`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `opter_name`, `result_json`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987006, 'E2E_IMP_GUA', 'bond_pool_import', 'BOND_POOL_IMP', '[E2E]担保债导入校验样本.xlsx', 10240, '{"poolId":2,"adjustMode":"调入"}', 4, 1, 3, '2', '[E2E]含担保人必选/归属/非ABS自选拦截与ABS双选合法', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', '管理员', '{"submitted":false,"blockingReasons":["请选择担保人","所选担保人不属于当前证券，请重新选择","仅 ABS 证券支持自选权益人"]}', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

INSERT INTO `sys_imp_tmp_detl` (`id`, `imp_detl_id`, `imp_id`, `row_no`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `fld001`, `fld002`, `fld011`, `fld012`, `fld013`, `fld014`, `fld020`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987007, 'E2E_IMPD_G1', 'E2E_IMP_GUA', 1, '2', '请选择担保人', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_GUA_MULTI.IB', '一级库', NULL, NULL, NULL, NULL, NULL, 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987008, 'E2E_IMPD_G2', 'E2E_IMP_GUA', 2, '2', '所选担保人不属于当前证券，请重新选择', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_GUA_MULTI.IB', '一级库', 'E2E_C008', '[E2E]内评4档主体有限公司', NULL, NULL, NULL, 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987009, 'E2E_IMPD_G3', 'E2E_IMP_GUA', 3, '2', '仅 ABS 证券支持自选权益人', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_GUA_MULTI.IB', '一级库', 'E2E_C003', '[E2E]内评2档主体有限公司', 'E2E_C001', '[E2E]内评1档主体有限公司', NULL, 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987010, 'E2E_IMPD_G4', 'E2E_IMP_GUA', 4, '1', '校验通过', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_SP_OV_ABS_GU.IB', '二级库', 'E2E_C021', '[E2E]ABS权益人主体有限公司', NULL, NULL, 'E2E_C020', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- ==== 永续债专项补齐07 ====
INSERT INTO `sys_imp_tmp` (`id`, `imp_id`, `biz_type`, `template_code`, `file_name`, `file_size`, `option_json`, `total_count`, `pass_count`, `fail_count`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `opter_name`, `result_json`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987007, 'E2E_IMP_YX', 'bond_pool_import', 'BOND_POOL_IMP', '[E2E]永续债导入校验样本.xlsx', 10240, '{"poolId":2,"adjustMode":"调入"}', 2, 1, 1, '2', '[E2E]永续1档入一级阻断/入二级通过', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', '管理员', '{"submitted":false,"blockingReasons":["目标池「一级库」不在特殊债调整后的允许范围内（仅 2 级）"]}', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

INSERT INTO `sys_imp_tmp_detl` (`id`, `imp_detl_id`, `imp_id`, `row_no`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `fld001`, `fld002`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987011, 'E2E_IMPD_Y1', 'E2E_IMP_YX', 1, '2', '目标池「一级库」不在特殊债调整后的允许范围内（仅 2 级）', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_SP_YX1.IB', '一级库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987012, 'E2E_IMPD_Y2', 'E2E_IMP_YX', 2, '1', '校验通过', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_SP_YX1.IB', '二级库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- ==== 次级债专项补齐07 ====
INSERT INTO `sys_imp_tmp` (`id`, `imp_id`, `biz_type`, `template_code`, `file_name`, `file_size`, `option_json`, `total_count`, `pass_count`, `fail_count`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `opter_name`, `result_json`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987008, 'E2E_IMP_CJ', 'bond_pool_import', 'BOND_POOL_IMP', '[E2E]次级债导入校验样本.xlsx', 10240, '{"poolId":3,"adjustMode":"调入"}', 2, 1, 1, '2', '[E2E]次级2档入二级阻断/入三级通过', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', '管理员', '{"submitted":false,"blockingReasons":["目标池「二级库」不在特殊债调整后的允许范围内（仅 3 级）"]}', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

INSERT INTO `sys_imp_tmp_detl` (`id`, `imp_detl_id`, `imp_id`, `row_no`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `fld001`, `fld002`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987013, 'E2E_IMPD_S1', 'E2E_IMP_CJ', 1, '2', '目标池「二级库」不在特殊债调整后的允许范围内（仅 3 级）', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_SP_CJ2.IB', '二级库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987014, 'E2E_IMPD_S2', 'E2E_IMP_CJ', 2, '1', '校验通过', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_SP_CJ2.IB', '三级库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- ==== 私募债专项补齐07 ====
INSERT INTO `sys_imp_tmp` (`id`, `imp_id`, `biz_type`, `template_code`, `file_name`, `file_size`, `option_json`, `total_count`, `pass_count`, `fail_count`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `opter_name`, `result_json`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987009, 'E2E_IMP_PV', 'bond_pool_import', 'BOND_POOL_IMP', '[E2E]私募债导入校验样本.xlsx', 10240, '{"poolId":3,"adjustMode":"调入"}', 2, 1, 1, '2', '[E2E]私募2档入二级阻断/入三级通过', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', '管理员', '{"submitted":false,"blockingReasons":["目标池「二级库」不在特殊债调整后的允许范围内（仅 3 级及更差）"]}', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

INSERT INTO `sys_imp_tmp_detl` (`id`, `imp_detl_id`, `imp_id`, `row_no`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `fld001`, `fld002`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987015, 'E2E_IMPD_P1', 'E2E_IMP_PV', 1, '2', '目标池「二级库」不在特殊债调整后的允许范围内（仅 3 级及更差）', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_SP_PV2.IB', '二级库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987016, 'E2E_IMPD_P2', 'E2E_IMP_PV', 2, '1', '校验通过', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_SP_PV2.IB', '三级库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- ==== 含权债专项补齐07 ====
INSERT INTO `sys_imp_tmp` (`id`, `imp_id`, `biz_type`, `template_code`, `file_name`, `file_size`, `option_json`, `total_count`, `pass_count`, `fail_count`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `opter_name`, `result_json`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987010, 'E2E_IMP_IR', 'bond_pool_import', 'BOND_POOL_IMP', '[E2E]含权债导入校验样本.xlsx', 10240, '{"poolId":4,"adjustMode":"调入"}', 2, 1, 1, '2', '[E2E]含权回售入三级阻断/到期短于行权入二级通过', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', '管理员', '{"submitted":false,"blockingReasons":["目标池「三级库」不在入库矩阵允许范围内（允许：四级库、五级库）"]}', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

INSERT INTO `sys_imp_tmp_detl` (`id`, `imp_detl_id`, `imp_id`, `row_no`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `fld001`, `fld002`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987017, 'E2E_IMPD_I1', 'E2E_IMP_IR', 1, '2', '目标池「三级库」不在入库矩阵允许范围内（允许：四级库、五级库）', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_IR_REP.IB', '三级库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987018, 'E2E_IMPD_I2', 'E2E_IMP_IR', 2, '1', '校验通过', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_IR_MAT.IB', '二级库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- ==== 可转债/可交换债/可分离转债专项补齐07 ====
INSERT INTO `sys_imp_tmp` (`id`, `imp_id`, `biz_type`, `template_code`, `file_name`, `file_size`, `option_json`, `total_count`, `pass_count`, `fail_count`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `opter_name`, `result_json`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987011, 'E2E_IMP_CVB', 'bond_pool_import', 'BOND_POOL_IMP', '[E2E]可转债导入校验样本.xlsx', 10240, '{"poolId":2,"adjustMode":"调入"}', 2, 1, 1, '2', '[E2E]转债入信用债一级库阻断/入核心库通过', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', '管理员', '{"submitted":false,"blockingReasons":["可转债、可交换债、信用风险缓释工具不适用信用债分级库"]}', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

INSERT INTO `sys_imp_tmp_detl` (`id`, `imp_detl_id`, `imp_id`, `row_no`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `fld001`, `fld002`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987019, 'E2E_IMPD_V1', 'E2E_IMP_CVB', 1, '2', '可转债、可交换债、信用风险缓释工具不适用信用债分级库', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_CVB_CORE.SH', '一级库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987020, 'E2E_IMPD_V2', 'E2E_IMP_CVB', 2, '1', '校验通过', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_CVB_CORE.SH', '核心库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- ==== 境外债专项补齐07 ====
INSERT INTO `sys_imp_tmp` (`id`, `imp_id`, `biz_type`, `template_code`, `file_name`, `file_size`, `option_json`, `total_count`, `pass_count`, `fail_count`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `opter_name`, `result_json`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987012, 'E2E_IMP_OFF', 'bond_pool_import', 'BOND_POOL_IMP', '[E2E]境外债导入校验样本.xlsx', 10240, '{"poolId":24,"adjustMode":"调入"}', 2, 2, 0, '1', '[E2E]重点观察/低评境外债不受评分矩阵限制全部通过', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', '管理员', '{"submitted":false,"blockingReasons":[]}', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

INSERT INTO `sys_imp_tmp_detl` (`id`, `imp_detl_id`, `imp_id`, `row_no`, `chk_rslt`, `chk_dscr`, `save_rslt`, `save_dscr`, `imp_time`, `opter_id`, `fld001`, `fld002`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(987021, 'E2E_IMPD_O1', 'E2E_IMP_OFF', 1, '1', '校验通过', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_OFF_HKD.JW', '境外债一级库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(987022, 'E2E_IMPD_O2', 'E2E_IMP_OFF', 2, '1', '校验通过', '0', '未保存', DATE_SUB(NOW(), INTERVAL 1 DAY), '1', 'E2E_OFF_USD.JW', '境外债二级库', 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- ==== 股票/基金流程与驳回11补齐07 ====
-- 覆盖：stock/fund 剩余6条 wf_flow_definition (117/118/120/123/124/126) + audit_status='11' 驳回待修改 + n104 步骤
INSERT INTO `ip_adjust_log_stock` (`id`, `stock_code`, `stock_name`, `stock_short_name`, `security_type`, `industry_code`, `industry_name`, `latest_rating`, `previous_rating`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(984017, 'E2E_STK01.SH', '[E2E]股票驳回11', 'E2E软件A', 'a_share', 'I65', '软件和信息技术服务业', 'buy', 'buy', '手工调整', '调入', 'E2E_SB_017', 106, '基础库', 'stock', 115, 'stock:normal-inbound', 'normalInbound', '11', '1', '管理员', '[E2E]股票驳回待修改11', 'reject_modify', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY), NULL, 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(984018, 'E2E_STK01.SH', '[E2E]股票快入117', 'E2E软件A', 'a_share', 'I65', '软件和信息技术服务业', 'buy', 'buy', '手工调整', '调入', 'E2E_SB_018', 106, '基础库', 'stock', 117, 'stock:fast-inbound', 'fastInbound', '20', '1', '管理员', '[E2E]覆盖stock:fast-inbound', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(984019, 'E2E_STK01.SH', '[E2E]股票快出118', 'E2E软件A', 'a_share', 'I65', '软件和信息技术服务业', 'buy', 'buy', '手工调整', '调出', 'E2E_SB_019', 106, '基础库', 'stock', 118, 'stock:fast-outbound', 'fastOutbound', '20', '1', '管理员', '[E2E]覆盖stock:fast-outbound', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(984020, 'E2E_STK01.SH', '[E2E]股票批出120', 'E2E软件A', 'a_share', 'I65', '软件和信息技术服务业', 'buy', 'buy', '手动批量调整', '调出', 'E2E_SB_020', 106, '基础库', 'stock', 120, 'stock:batch-outbound', 'batchOutbound', '20', '1', '管理员', '[E2E]覆盖stock:batch-outbound', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY));

INSERT INTO `ip_adjust_step_stock` (`id`, `adjust_log_id`, `adjust_batch_no`, `flow_node_id`, `node_code`, `node_label`, `node_type`, `approval_strategy`, `sort_order`, `step_status`, `handler_id`, `handler_name`, `process_action`, `process_comment`, `start_time`, `process_time`, `crte_time`, `updt_time`) VALUES
(984403, 984017, 'E2E_SB_017', 11504, 'n104', '研究员A修改', 'approval', 'initiator', 2, 'pending', '1', '管理员', NULL, '[E2E]股票驳回11待修改步骤', DATE_SUB(NOW(), INTERVAL 1 DAY), NULL, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

INSERT INTO `ip_adjust_log_fund` (`id`, `fund_code`, `fund_name`, `fund_short_name`, `security_type`, `fund_score`, `fund_investment_type`, `need_risk_leader_approval`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(985018, 'E2E_FND01.SH', '[E2E]基金驳回11', 'E2E-ETF', 'etf_fund', 88.5, 'stock', 0, '手工调整', '调入', 'E2E_FB_018', 145, '母公司基础基金池', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '11', '1', '管理员', '[E2E]基金驳回待修改11', 'reject_modify', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY), NULL, 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(985019, 'E2E_FND01.SH', '[E2E]基金快入123', 'E2E-ETF', 'etf_fund', 88.5, 'stock', 0, '手工调整', '调入', 'E2E_FB_019', 145, '母公司基础基金池', 'fund', 123, 'fund:fast-inbound', 'fastInbound', '20', '1', '管理员', '[E2E]覆盖fund:fast-inbound', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(985020, 'E2E_FND01.SH', '[E2E]基金快出124', 'E2E-ETF', 'etf_fund', 88.5, 'stock', 0, '手工调整', '调出', 'E2E_FB_020', 145, '母公司基础基金池', 'fund', 124, 'fund:fast-outbound', 'fastOutbound', '20', '1', '管理员', '[E2E]覆盖fund:fast-outbound', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(985021, 'E2E_FND01.SH', '[E2E]基金批出126', 'E2E-ETF', 'etf_fund', 88.5, 'stock', 0, '手动批量调整', '调出', 'E2E_FB_021', 145, '母公司基础基金池', 'fund', 126, 'fund:batch-outbound', 'batchOutbound', '20', '1', '管理员', '[E2E]覆盖fund:batch-outbound', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY));

INSERT INTO `ip_adjust_step_fund` (`id`, `adjust_log_id`, `adjust_batch_no`, `flow_node_id`, `node_code`, `node_label`, `node_type`, `approval_strategy`, `sort_order`, `step_status`, `handler_id`, `handler_name`, `process_action`, `process_comment`, `start_time`, `process_time`, `crte_time`, `updt_time`) VALUES
(985403, 985018, 'E2E_FB_018', 12104, 'n104', '研究员A修改', 'approval', 'initiator', 2, 'pending', '1', '管理员', NULL, '[E2E]基金驳回11待修改步骤', DATE_SUB(NOW(), INTERVAL 1 DAY), NULL, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));
