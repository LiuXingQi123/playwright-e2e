-- ============================================================
-- 05 - 股票域与基金域专项测试数据
-- MySQL version: 8.0.33 | Charset: utf8mb4
-- 说明：覆盖股票(A/B/H/港股、5档评级、行业、退市)与基金(5类型、清盘、临时码、净值、限仓/冻结)
-- 幂等策略：按 E2E_ 前缀与 980000+ 专属 ID 执行 DELETE（严禁 TRUNCATE）
-- ============================================================

USE `znty_rrs`;
SET NAMES utf8mb4;

DELETE FROM `ip_pool_status_fund` WHERE `adjust_batch_no` LIKE 'E2E_%' OR `id` BETWEEN 985301 AND 985399;
DELETE FROM `rrs_fund_nav` WHERE `fund_code` LIKE 'E2E_%' OR `id` BETWEEN 985201 AND 985299;
DELETE FROM `rrs_temp_fund_code` WHERE `temp_fund_code` LIKE 'E2E_%' OR `id` BETWEEN 985101 AND 985199;
DELETE FROM `rrs_fundinfo` WHERE `fund_code` LIKE 'E2E_%' OR `id` BETWEEN 985001 AND 985099;
DELETE FROM `ip_pool_status_stock` WHERE `adjust_batch_no` LIKE 'E2E_%' OR `id` BETWEEN 984301 AND 984399;
DELETE FROM `rrs_stock_manager` WHERE `stock_code` LIKE 'E2E_%' OR `id` BETWEEN 984201 AND 984299;
DELETE FROM `rrs_stock_rating` WHERE `stock_code` LIKE 'E2E_%' OR `id` BETWEEN 984101 AND 984199;
DELETE FROM `rrs_stockinfo` WHERE `stock_code` LIKE 'E2E_%' OR `id` BETWEEN 984001 AND 984099;

-- 股票主档（8 条）
INSERT INTO `rrs_stockinfo` (`id`, `stock_code`, `stock_name`, `stock_short_name`, `industry_code`, `industry_name`, `security_type`, `security_status`, `market_code`, `currency_code`, `list_date`, `delist_date`, `previous_close_price`, `data_date`, `source_system`, `memo`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(984001, 'E2E_STK01.SH', '[E2E]A股软件buy', 'E2E软件A', 'I65', '软件和信息技术服务业', 'a_share', 'L', 'SSE', 'CNY', '2020-01-01', NULL, 25.5, CURDATE(), 'E2E', '匹配137软件行业/109核心库buy', 0, NOW(), NOW()),
(984002, 'E2E_STK02.SZ', '[E2E]A股医药overweight', 'E2E医药A', 'C27', '医药制造业', 'a_share', 'L', 'SZSE', 'CNY', '2020-01-01', NULL, 18.2, CURDATE(), 'E2E', '匹配138医药行业', 0, NOW(), NOW()),
(984003, 'E2E_STK03.SH', '[E2E]A股金融neutral', 'E2E金融A', 'J66', '金融业', 'a_share', 'L', 'SSE', 'CNY', '2020-01-01', NULL, 12, CURDATE(), 'E2E', '109核心库拦截neutral/126指数跳过行业', 0, NOW(), NOW()),
(984004, 'E2E_STK04.SZ', '[E2E]A股制造underweight', 'E2E制造A', 'C35', '制造业', 'a_share', 'L', 'SZSE', 'CNY', '2020-01-01', NULL, 9.8, CURDATE(), 'E2E', '行业不符137/138+评级不符109', 0, NOW(), NOW()),
(984005, 'E2E_STK05.SH', '[E2E]A股sell退市D', 'E2E退市A', 'C35', '制造业', 'a_share', 'D', 'SSE', 'CNY', '2018-01-01', DATE_SUB(CURDATE(), INTERVAL 10 DAY), 1.5, CURDATE(), 'E2E', 'sell评级+退市D', 0, NOW(), NOW()),
(984006, 'E2E_STK06.SH', '[E2E]B股样本', 'E2EB股', 'C35', '制造业', 'b_share', 'L', 'SSE', 'USD', '2015-01-01', NULL, 2.3, CURDATE(), 'E2E', 'dict_security_type=b_share', 0, NOW(), NOW()),
(984007, 'E2E_STK07.HK', '[E2E]H股软件buy', 'E2EH股软件', 'I65', '软件和信息技术服务业', 'h_share', 'L', 'HKEX', 'HKD', '2019-01-01', NULL, 88, CURDATE(), 'E2E', '匹配120港股软件/142港股核心buy', 0, NOW(), NOW()),
(984008, 'E2E_STK08.HK', '[E2E]港股neutral', 'E2E港股中性', 'C35', '制造业', 'hk_share', 'L', 'HKEX', 'HKD', '2019-01-01', NULL, 40, CURDATE(), 'E2E', '142港股核心拦截neutral', 0, NOW(), NOW());

-- 股票评级（buy/overweight/neutral/underweight/sell 全 5 档）
INSERT INTO `rrs_stock_rating` (`id`, `stock_code`, `rating_code`, `rating_date`, `researcher_id`, `remark`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(984101, 'E2E_STK01.SH', 'buy', NOW(), '2', '[E2E]buy', 0, NOW(), NOW()),
(984102, 'E2E_STK02.SZ', 'overweight', NOW(), '2', '[E2E]overweight', 0, NOW(), NOW()),
(984103, 'E2E_STK03.SH', 'neutral', NOW(), '2', '[E2E]neutral', 0, NOW(), NOW()),
(984104, 'E2E_STK04.SZ', 'underweight', NOW(), '2', '[E2E]underweight', 0, NOW(), NOW()),
(984105, 'E2E_STK05.SH', 'sell', NOW(), '2', '[E2E]sell', 0, NOW(), NOW()),
(984106, 'E2E_STK07.HK', 'buy', NOW(), '2', '[E2E]buy', 0, NOW(), NOW()),
(984107, 'E2E_STK08.HK', 'neutral', NOW(), '2', '[E2E]neutral', 0, NOW(), NOW());

-- 股票责任研究员映射
INSERT INTO `rrs_stock_manager` (`id`, `stock_code`, `user_id`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(984201, 'E2E_STK01.SH', '2', 0, NOW(), NOW()),
(984202, 'E2E_STK02.SZ', '2', 0, NOW(), NOW());

-- 股票池状态样本（含109核心库30天冻结期）
INSERT INTO `ip_pool_status_stock` (`id`, `stock_code`, `stock_name`, `stock_short_name`, `security_type`, `industry_code`, `industry_name`, `latest_rating`, `previous_rating`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `adjust_log_id`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(984301, 'E2E_STK01.SH', '[E2E]A股软件buy', 'E2E软件A', 'a_share', 'I65', '软件和信息技术服务业', 'buy', 'overweight', '手工调整', '调入', 'E2E_SB_001', 984001, 106, '基础库', 'stock', 115, 'stock:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]基础库在池', '[E2E]同意', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(984302, 'E2E_STK02.SZ', '[E2E]A股医药overweight', 'E2E医药A', 'a_share', 'C27', '医药制造业', 'overweight', 'buy', '手工调整', '调入', 'E2E_SB_002', 984002, 109, '核心库', 'stock', 115, 'stock:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]30天冻结期内', '[E2E]同意', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY));

-- 基金主档（7 条，含5类型/清盘D/临时转正目标）
INSERT INTO `rrs_fundinfo` (`id`, `fund_code`, `fund_name`, `fund_short_name`, `security_type`, `security_status`, `market_code`, `currency_code`, `establishment_date`, `list_date`, `delist_date`, `fund_company_code`, `fund_company_name`, `is_h`, `is_hksc`, `latest_nav`, `data_date`, `source_system`, `security_source`, `memo`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(985001, 'E2E_FND01.SH', '[E2E]ETF基金正常', 'E2E-ETF', 'etf_fund', 'L', 'SSE', 'CNY', '2020-01-01', '2020-02-01', NULL, 'E2E_FC1', '[E2E]测试基金公司', 0, 0, 1.25, CURDATE(), 'E2E', 'official', 'etf_fund正常', 0, NOW(), NOW()),
(985002, 'E2E_FND02.SZ', '[E2E]LOF基金正常', 'E2E-LOF', 'lof_fund', 'L', 'SZSE', 'CNY', '2020-01-01', '2020-02-01', NULL, 'E2E_FC1', '[E2E]测试基金公司', 0, 0, 1.48, CURDATE(), 'E2E', 'official', 'lof_fund正常', 0, NOW(), NOW()),
(985003, 'E2E_FND03.OF', '[E2E]开放式基金', 'E2E-开放', 'open_fund', 'L', 'OTC', 'CNY', '2020-01-01', NULL, NULL, 'E2E_FC1', '[E2E]测试基金公司', 0, 0, 1, CURDATE(), 'E2E', 'official', 'open_fund正常', 0, NOW(), NOW()),
(985004, 'E2E_FND04.SH', '[E2E]封闭式基金', 'E2E-封闭', 'closed_fund', 'L', 'SSE', 'CNY', '2020-01-01', '2020-02-01', NULL, 'E2E_FC1', '[E2E]测试基金公司', 0, 0, 0.98, CURDATE(), 'E2E', 'official', 'closed_fund', 0, NOW(), NOW()),
(985005, 'E2E_FND05.OF', '[E2E]QDII基金', 'E2E-QDII', 'qdii_fund', 'L', 'QDII', 'USD', '2021-01-01', NULL, NULL, 'E2E_FC1', '[E2E]测试基金公司', 0, 0, 1.12, CURDATE(), 'E2E', 'official', 'qdii_fund', 0, NOW(), NOW()),
(985006, 'E2E_FND06.OF', '[E2E]终止清盘基金D', 'E2E-清盘', 'open_fund', 'D', 'OTC', 'CNY', '2018-01-01', NULL, DATE_SUB(CURDATE(), INTERVAL 10 DAY), 'E2E_FC1', '[E2E]测试基金公司', 0, 0, 0.65, CURDATE(), 'E2E', 'official', '清盘基金拦截', 0, NOW(), NOW()),
(985007, 'E2E_FND_REAL.SH', '[E2E]基金临时转正目标', 'E2E-基正式', 'etf_fund', 'L', 'SSE', 'CNY', '2026-10-01', '2026-10-15', NULL, 'E2E_FC1', '[E2E]测试基金公司', 0, 0, 1.01, CURDATE(), 'E2E', 'official', '任务21fund_temp_code_replace目标', 0, NOW(), NOW());

-- 基金临时代码（temporary/updated/deleted）
INSERT INTO `rrs_temp_fund_code` (`id`, `temp_fund_code`, `temp_fund_short_name`, `temp_security_type`, `temp_market_code`, `temp_issue_date`, `fund_code`, `fund_name`, `fund_short_name`, `market_code`, `security_type`, `update_time`, `status`, `is_deleted`, `oprt_source`, `memo`, `crte_time`, `updt_time`) VALUES
(985101, 'E2E_TFND01', '[E2E]临基待转正', 'etf_fund', 'SSE', DATE_SUB(CURDATE(), INTERVAL 10 DAY), 'E2E_FND_REAL.SH', '[E2E]基金临时转正目标', 'E2E-基正式', 'SSE', 'etf_fund', NULL, 'temporary', 0, 'manual', '[E2E]任务21待替换', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(985102, 'E2E_TFND02', '[E2E]临基已更新', 'etf_fund', 'SSE', DATE_SUB(CURDATE(), INTERVAL 10 DAY), 'E2E_FND01.SH', '[E2E]ETF基金正常', 'E2E-ETF', 'SSE', 'etf_fund', DATE_SUB(NOW(), INTERVAL 1 DAY), 'updated', 0, 'job', '[E2E]TempStatus=updated', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(985103, 'E2E_TFND03', '[E2E]临基已删除', 'open_fund', 'OTC', DATE_SUB(CURDATE(), INTERVAL 10 DAY), NULL, NULL, NULL, NULL, NULL, NULL, 'deleted', 1, 'manual', '[E2E]TempStatus=deleted', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- 基金净值样本
INSERT INTO `rrs_fund_nav` (`id`, `fund_code`, `trade_date`, `announcement_date`, `currency_code`, `unit_nav`, `unit_nav_growth_rate`, `accumulated_nav`, `source_system`, `memo`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(985201, 'E2E_FND01.SH', CURDATE(), CURDATE(), 'CNY', 1.25, 0.5, 1.45, 'E2E', '[E2E]ETF最新净值', 0, NOW(), NOW()),
(985202, 'E2E_FND02.SZ', CURDATE(), CURDATE(), 'CNY', 1.48, -0.2, 1.88, 'E2E', '[E2E]LOF最新净值', 0, NOW(), NOW());

-- 基金池状态样本（含146限仓+冻结期、任务21待替换）
INSERT INTO `ip_pool_status_fund` (`id`, `fund_code`, `fund_name`, `fund_short_name`, `security_type`, `fund_score`, `fund_investment_type`, `need_risk_leader_approval`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `adjust_log_id`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(985301, 'E2E_FND01.SH', '[E2E]ETF基金正常', 'E2E-ETF', 'etf_fund', 88.5, 'stock', 0, '手工调整', '调入', 'E2E_FB_001', 985001, 145, '母公司基础基金池', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]基础基金池在池', '[E2E]同意', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(985302, 'E2E_FND02.SZ', '[E2E]LOF基金正常', 'E2E-LOF', 'lof_fund', 82, 'equity_hybrid', 0, '手工调整', '调入', 'E2E_FB_002', 985002, 146, '母公司核心基金池', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]核心基金池30天冻结+60<=#rate<=100', '[E2E]同意', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(985303, 'E2E_TFND01', '[E2E]临基待转正', 'E2E-临基', 'etf_fund', 80, 'money_market', 1, '手工调整', '调入', 'E2E_FB_003', 985003, 145, '母公司基础基金池', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]任务21在池待替换', '[E2E]同意', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY));

-- ==== 补齐扩展段 ====
-- 补齐剩余 4 种股票类型(8/8 全覆盖)
INSERT INTO `rrs_stockinfo` (`id`, `stock_code`, `stock_name`, `stock_short_name`, `industry_code`, `industry_name`, `security_type`, `security_status`, `market_code`, `currency_code`, `data_date`, `source_system`, `memo`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(984009, 'E2E_STK09.NQ', '[E2E]NET/STAQ股', 'E2E老三板', 'C35', '制造业', 'net_staq_share', 'L', 'OTC', 'CNY', CURDATE(), 'E2E', 'dict=net_staq_share', 0, NOW(), NOW()),
(984010, 'E2E_STK10.BJ', '[E2E]三板股', 'E2E三板A', 'C35', '制造业', 'third_board_share', 'L', 'BSE', 'CNY', CURDATE(), 'E2E', 'dict=third_board_share', 0, NOW(), NOW()),
(984011, 'E2E_STK11.BJ', '[E2E]三板B股', 'E2E三板B', 'C35', '制造业', 'third_board_b', 'L', 'BSE', 'USD', CURDATE(), 'E2E', 'dict=third_board_b', 0, NOW(), NOW()),
(984012, 'E2E_STK12.SH', '[E2E]S股样本', 'E2E-S股', 'C35', '制造业', 's_share', 'L', 'SSE', 'CNY', CURDATE(), 'E2E', 'dict=s_share', 0, NOW(), NOW());

-- 补齐股票满容123(2/2)、港股141在池、00在途冲突
INSERT INTO `ip_pool_status_stock` (`id`, `stock_code`, `stock_name`, `stock_short_name`, `security_type`, `industry_code`, `industry_name`, `latest_rating`, `previous_rating`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `adjust_log_id`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(984303, 'E2E_STK01.SH', '[E2E]A股软件buy', 'E2E软件A', 'a_share', 'I65', '软件和信息技术服务业', 'buy', 'buy', '手工调整', '调入', 'E2E_SB_003', 984003, 123, '兴业安保优选股票池', 'stock_product', 115, 'stock:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]满容占1/2', 'ok', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(984304, 'E2E_STK02.SZ', '[E2E]A股医药overweight', 'E2E医药A', 'a_share', 'C27', '医药制造业', 'overweight', 'buy', '手工调整', '调入', 'E2E_SB_004', 984004, 123, '兴业安保优选股票池', 'stock_product', 115, 'stock:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]满容占2/2', 'ok', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(984305, 'E2E_STK07.HK', '[E2E]H股软件buy', 'E2EH股软件', 'h_share', 'I65', '软件和信息技术服务业', 'buy', 'buy', '手工调整', '调入', 'E2E_SB_005', 984005, 141, '港股基础库', 'stock', 115, 'stock:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]港股在池', 'ok', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(984306, 'E2E_STK03.SH', '[E2E]A股金融neutral', 'E2E金融A', 'a_share', 'J66', '金融业', 'neutral', 'neutral', '手工调整', '调入', 'E2E_SB_006', 984006, 106, '基础库', 'stock', 115, 'stock:normal-inbound', 'normalInbound', '00', '1', '管理员', '[E2E]股票在途冲突00', 'pending', DATE_SUB(NOW(), INTERVAL 1 DAY), NULL, NULL, 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- 补齐基金 bond_hybrid/other、151满容占满(2/2)、00在途冲突
INSERT INTO `ip_pool_status_fund` (`id`, `fund_code`, `fund_name`, `fund_short_name`, `security_type`, `fund_score`, `fund_investment_type`, `need_risk_leader_approval`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `adjust_log_id`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(985304, 'E2E_FND04.SH', '[E2E]封闭式基金', 'E2E-封闭', 'closed_fund', 76, 'bond_hybrid', 0, '手工调整', '调入', 'E2E_FB_004', 985004, 151, '沪深300ETF发起式联接基础基金库', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]满容占1/2 & bond_hybrid', 'ok', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(985305, 'E2E_FND05.OF', '[E2E]QDII基金', 'E2E-QDII', 'qdii_fund', 79, 'other', 1, '手工调整', '调入', 'E2E_FB_005', 985005, 151, '沪深300ETF发起式联接基础基金库', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]满容占2/2 & other', 'ok', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(985306, 'E2E_FND03.OF', '[E2E]开放式基金', 'E2E-开放', 'open_fund', 81, 'money_market', 0, '手工调整', '调入', 'E2E_FB_006', 985006, 145, '母公司基础基金池', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '00', '1', '管理员', '[E2E]基金在途冲突00', 'pending', DATE_SUB(NOW(), INTERVAL 1 DAY), NULL, NULL, 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

-- ==== 关联修复段05 ====
-- 补齐股票评级历史变更对比 + 134锁池/142港股核心/160基金锁池
INSERT INTO `rrs_stock_rating` (`id`, `stock_code`, `rating_code`, `rating_date`, `researcher_id`, `remark`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(984108, 'E2E_STK01.SH', 'overweight', DATE_SUB(NOW(), INTERVAL 30 DAY), '2', '[E2E]历史评级overweight->buy', 0, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY));

-- ==== 开关与报错补齐段05 ====
-- 冻结期股票池109内 audit_status='20' 且 entry_time=NULL（测 股票入池时间缺失，无法复核冻结期）
INSERT INTO `ip_pool_status_stock` (`id`, `stock_code`, `stock_name`, `stock_short_name`, `security_type`, `industry_code`, `industry_name`, `latest_rating`, `previous_rating`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `adjust_log_id`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(984307, 'E2E_STK03.SH', '[E2E]A股金融neutral', 'E2E金融A', 'a_share', 'J66', '金融业', 'neutral', 'neutral', '手工调整', '调入', 'E2E_SB_016', 984016, 109, '核心库', 'stock', 115, 'stock:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]股票冻结缺entry_time', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), NULL, 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY));

-- ==== 临时码补齐05 ====
-- 基金临时码占位主档 (security_source='temporary') + 正式目标
INSERT INTO `rrs_fundinfo` (`id`, `fund_code`, `fund_name`, `fund_short_name`, `security_type`, `security_status`, `market_code`, `currency_code`, `establishment_date`, `fund_company_code`, `fund_company_name`, `is_h`, `is_hksc`, `latest_nav`, `data_date`, `source_system`, `security_source`, `memo`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(985008, 'E2E_TFND01', '[E2E]临基待转正占位', 'E2E-临占位', 'etf_fund', 'L', 'SSE', 'CNY', '2026-10-01', 'E2E_FC1', '[E2E]测试基金公司', 0, 0, 1.00, CURDATE(), 'E2E', 'temporary', '临时基金占位主档', 0, NOW(), NOW()),
(985009, 'E2E_TFND_PND', '[E2E]临基在途00占位', 'E2E-临在途', 'etf_fund', 'L', 'SSE', 'CNY', '2026-10-01', 'E2E_FC1', '[E2E]测试基金公司', 0, 0, 1.00, CURDATE(), 'E2E', 'temporary', '在途00待替换占位', 0, NOW(), NOW()),
(985010, 'E2E_TFND_FREE', '[E2E]临基未引用占位', 'E2E-临未引', 'open_fund', 'L', 'OTC', 'CNY', '2026-10-01', 'E2E_FC1', '[E2E]测试基金公司', 0, 0, 1.00, CURDATE(), 'E2E', 'temporary', '未引用可删占位', 0, NOW(), NOW()),
(985011, 'E2E_TFND_DUP', '[E2E]临基重复关联占位', 'E2E-临重联', 'etf_fund', 'L', 'SSE', 'CNY', '2026-10-01', 'E2E_FC1', '[E2E]测试基金公司', 0, 0, 1.00, CURDATE(), 'E2E', 'temporary', '重复关联拦截占位', 0, NOW(), NOW()),
(985012, 'E2E_TFND_MTX', '[E2E]临基互斥冲突占位', 'E2E-临互斥', 'etf_fund', 'L', 'OTC', 'CNY', '2026-10-01', 'E2E_FC1', '[E2E]测试基金公司', 0, 0, 1.00, CURDATE(), 'E2E', 'temporary', '145/158互斥冲突占位', 0, NOW(), NOW()),
(985013, 'E2E_TFND_MISM', '[E2E]临基市场不匹占位', 'E2E-临不匹', 'etf_fund', 'L', 'SSE', 'CNY', '2026-10-01', 'E2E_FC1', '[E2E]测试基金公司', 0, 0, 1.00, CURDATE(), 'E2E', 'temporary', '市场/类型不匹占位', 0, NOW(), NOW()),
(985014, 'E2E_FND_MTX_R.OF', '[E2E]正式基金互斥目标', 'E2E-基互斥', 'open_fund', 'L', 'OTC', 'CNY', '2026-10-01', 'E2E_FC1', '[E2E]测试基金公司', 0, 0, 1.00, CURDATE(), 'E2E', 'official', '互斥转正目标', 0, NOW(), NOW()),
(985015, 'E2E_FND_MISM_R.SZ', '[E2E]正式基金市场不匹', 'E2E-基不匹', 'lof_fund', 'L', 'SZSE', 'CNY', '2026-10-01', 'E2E_FC1', '[E2E]测试基金公司', 0, 0, 1.00, CURDATE(), 'E2E', 'official', 'SZSE/lof_fund不匹SSE/etf_fund', 0, NOW(), NOW());

INSERT INTO `rrs_temp_fund_code` (`id`, `temp_fund_code`, `temp_fund_short_name`, `temp_security_type`, `temp_market_code`, `temp_issue_date`, `fund_code`, `fund_name`, `fund_short_name`, `market_code`, `security_type`, `update_time`, `status`, `is_deleted`, `oprt_source`, `memo`, `crte_time`, `updt_time`) VALUES
(985104, 'E2E_TFND_PND', '[E2E]临基在途00', 'etf_fund', 'SSE', DATE_SUB(CURDATE(), INTERVAL 10 DAY), 'E2E_FND_REAL.SH', '[E2E]基金临时转正目标', 'E2E-基正式', 'SSE', 'etf_fund', NULL, 'temporary', 0, 'manual', '[E2E]在途00待替换', DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(985105, 'E2E_TFND_FREE', '[E2E]临基未引用', 'open_fund', 'OTC', DATE_SUB(CURDATE(), INTERVAL 10 DAY), NULL, NULL, NULL, NULL, NULL, NULL, 'temporary', 0, 'manual', '[E2E]未引用可删/取消/调库', DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(985106, 'E2E_TFND_DUP', '[E2E]临基重复关联', 'etf_fund', 'SSE', DATE_SUB(CURDATE(), INTERVAL 10 DAY), 'E2E_FND_REAL.SH', '[E2E]基金临时转正目标', 'E2E-基正式', 'SSE', 'etf_fund', NULL, 'temporary', 0, 'manual', '[E2E]重复关联E2E_FND_REAL.SH', DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(985107, 'E2E_TFND_MTX', '[E2E]临基互斥冲突', 'open_fund', 'OTC', DATE_SUB(CURDATE(), INTERVAL 10 DAY), 'E2E_FND_MTX_R.OF', '[E2E]正式基金互斥目标', 'E2E-基互斥', 'OTC', 'open_fund', NULL, 'temporary', 0, 'manual', '[E2E]145/158互斥冲突', DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(985108, 'E2E_TFND_MISM', '[E2E]临基市场不匹', 'etf_fund', 'SSE', DATE_SUB(CURDATE(), INTERVAL 10 DAY), 'E2E_FND_MISM_R.SZ', '[E2E]正式基金市场不匹', 'E2E-基不匹', 'SZSE', 'lof_fund', NULL, 'temporary', 0, 'manual', '[E2E]市场/类型不匹', DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY));

INSERT INTO `ip_pool_status_fund` (`id`, `fund_code`, `fund_name`, `fund_short_name`, `security_type`, `fund_score`, `fund_investment_type`, `need_risk_leader_approval`, `adjust_type`, `adjust_mode`, `adjust_batch_no`, `adjust_log_id`, `target_pool_id`, `target_pool_name`, `pool_type`, `flow_id`, `flow_key`, `flow_type`, `audit_status`, `adjuster_id`, `adjuster_name`, `adjust_reason`, `adjust_advice`, `submit_time`, `audit_time`, `entry_time`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(985307, 'E2E_TFND_PND', '[E2E]临基在途00', 'E2E-临在途', 'etf_fund', 80.0, 'stock', 0, '手工调整', '调入', 'E2E_FB_015', 985015, 145, '母公司基础基金池', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '00', '1', '管理员', '[E2E]临基在途00待替换', 'pending', DATE_SUB(NOW(), INTERVAL 1 DAY), NULL, NULL, 0, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(985308, 'E2E_TFND_MTX', '[E2E]临基互斥冲突', 'E2E-临互斥', 'open_fund', 80.0, 'other', 0, '手工调整', '调入', 'E2E_FB_016', 985016, 145, '母公司基础基金池', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]临基在145基础池', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(985309, 'E2E_TFND_MTX', '[E2E]临基互斥冲突', 'E2E-临互斥', 'open_fund', 80.0, 'other', 0, '手工调整', '调入', 'E2E_FB_017', 985017, 158, '量化和指数产品禁止库控制2000', 'fund', 121, 'fund:normal-inbound', 'normalInbound', '20', '1', '管理员', '[E2E]临基同时在158互斥池', 'ok', DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY));
