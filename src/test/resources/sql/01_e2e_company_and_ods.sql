-- ============================================================
-- 01 - 主体、外部评级、观察名单、Wind变更与财务样本
-- MySQL version: 8.0.33 | Charset: utf8mb4
-- 说明：跨库脚本：先写入 ais_inv_ods，再切换 ais_inv_analysis
-- 幂等策略：按 E2E_ 前缀与 980000+ 专属 ID 执行 DELETE（严禁 TRUNCATE）
-- ============================================================

USE `ais_inv_ods`;
SET NAMES utf8mb4;

-- 清理 ais_inv_ods 中 E2E 数据
DELETE FROM `wind_companyfinancial` WHERE `COMPANYCODE` LIKE 'E2E_%';
DELETE FROM `wind_cbondchangewindcode` WHERE `OBJECT_ID` LIKE 'E2E_%';
DELETE FROM `wind_windcustomcode` WHERE `OBJECT_ID` LIKE 'E2E_%';
DELETE FROM `wind_cbondissuer` WHERE `object_id` LIKE 'E2E_%';
DELETE FROM `wind_cbondissuerrating` WHERE `object_id` LIKE 'E2E_%';
DELETE FROM `wind_compintroduction` WHERE `COMP_ID` LIKE 'E2E_%';

-- 25 个 E2E 主体全量覆盖内评8档/外评/观察/禁投/CRMW/ABS/担保
INSERT INTO `wind_compintroduction` (`COMP_ID`, `COMP_NAME`, `COMP_SNAME`, `COMP_NAME_ENG`, `COMP_SNAMEENG`, `PROVINCE`, `CITY`, `ADDRESS`, `OFFICE`, `REGISTERNUMBER`, `REGCAPITAL`, `CURRENCYCODE`, `FOUNDDATE`, `ENDDATE`, `COMP_TYPE`, `COMP_PROPERTY`, `COUNTRY`, `COMPANY_TYPE`, `S_INFO_TOTALEMPLOYEES`, `S_INFO_ORG_CODE`, `IS_LISTED`, `S_INFO_COMPTYPE`, `IS_REGISTERED`, `DISTRICT`, `OPDATE`, `OPMODE`) VALUES
('E2E_C001', '[E2E]内评1档主体有限公司', 'E2E内评1', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C001', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C002', '[E2E]内评2+档主体有限公司', 'E2E内评2+', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C002', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C003', '[E2E]内评2档主体有限公司', 'E2E内评2', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C003', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C004', '[E2E]内评2-档主体有限公司', 'E2E内评2-', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C004', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '地方国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C005', '[E2E]内评3+档主体有限公司', 'E2E内评3+', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C005', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '民营企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C006', '[E2E]内评3档主体有限公司', 'E2E内评3', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C006', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '地方国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C007', '[E2E]内评3-档主体有限公司', 'E2E内评3-', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C007', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '民营企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C008', '[E2E]内评4档主体有限公司', 'E2E内评4', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C008', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '民营企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C009', '[E2E]观察池主体有限公司', 'E2E观察主体', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C009', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C010', '[E2E]禁投库主体A有限公司', 'E2E禁投A', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C010', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '民营企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C011', '[E2E]重点观察主体有限公司', 'E2E重点观察', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C011', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '民营企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C012', '[E2E]黑名单出池AA+主体', 'E2E黑名单出', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C012', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C013', '[E2E]黑名单无外评留池主体', 'E2E无外评', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C013', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C014', '[E2E]非认可机构低评主体', 'E2E非认可', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C014', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '民营企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C015', '[E2E]CRMW创设方3档合规', 'E2E创设3档', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C015', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C016', '[E2E]CRMW创设方3-预警', 'E2E创设预警', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C016', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '民营企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C017', '[E2E]CRMW创设方禁投B', 'E2E创设禁投', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C017', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '民营企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C018', '[E2E]CRMW创设方观察池', 'E2E创设观察', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C018', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C019', '[E2E]CRMW创设方缺内评', 'E2E创设缺评', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C019', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C020', '[E2E]担保人1档主体有限公司', 'E2E担保1档', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C020', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C021', '[E2E]ABS权益人主体有限公司', 'E2E权益人', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C021', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C022', '[E2E]观察名单移除测试主体', 'E2E观察移除', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C022', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C023', '[E2E]不可识别外评主体', 'E2E脏外评', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C023', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '民营企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C024', '[E2E]超一年历史低评主体', 'E2E过期低评', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C024', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0'),
('E2E_C025', '[E2E]观察2升3切换主体', 'E2E观察2升3', NULL, NULL, '江苏省', '南京市', '[E2E]测试地址-E2E_C025', NULL, NULL, 100000, 'CNY', '20100101', NULL, '有限责任公司', '国有企业', '中国', '企业', 1000, NULL, '0', NULL, '1', NULL, CURDATE(), '0');

-- 外部评级：覆盖认可机构2/4/5/14、非认可99、超1年过期、脏评级、历史AAA
INSERT INTO `wind_cbondissuerrating` (`object_id`, `s_info_compname`, `ann_dt`, `b_rate_style`, `b_info_creditrating`, `b_rate_ratingoutlook`, `b_info_creditratingagency`, `s_info_compcode`, `b_info_creditratingexplain`, `b_info_precreditrating`, `b_creditratingchange`, `b_info_issuerratetype`, `ann_dt2`, `opdate`, `opmode`) VALUES
('E2E_RT_001', '[E2E]内评1档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '2', 'E2E_C001', '[E2E]矩阵1档/强担保/无观察', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_002', '[E2E]内评2+档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '2', 'E2E_C002', '[E2E]矩阵2+档', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_003', '[E2E]内评2档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA+', 518003000, '4', 'E2E_C003', '[E2E]矩阵2档', 'AA+', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_004', '[E2E]内评2-档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA+', 518003000, '5', 'E2E_C004', '[E2E]矩阵2-档/城投财务', 'AA+', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_005', '[E2E]内评3+档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA', 518003000, '14', 'E2E_C005', '[E2E]矩阵3+档/产业财务', 'AA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_006', '[E2E]内评3档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA', 518003000, '2', 'E2E_C006', '[E2E]矩阵3档/CRMW刚好3档不告警', 'AA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_007', '[E2E]内评3-档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA-', 518003000, '2', 'E2E_C007', '[E2E]矩阵3-档/外评AA-', 'AA-', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_008', '[E2E]内评4档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'A+', 518003000, '5', 'E2E_C008', '[E2E]矩阵4档/外评低于AA-', 'A+', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_009', '[E2E]观察池主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA+', 518003000, '2', 'E2E_C009', '[E2E]ais observe_type=2 观察池16', 'AA+', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_010', '[E2E]禁投库主体A有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA-', 518003000, '4', 'E2E_C010', '[E2E]已在15禁投库', 'AA-', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_011', '[E2E]重点观察主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA+', 518003000, '2', 'E2E_C011', '[E2E]ais observe_type=3 重点观察23', 'AA+', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_012', '[E2E]黑名单出池AA+主体', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA+', 518003000, '2', 'E2E_C012', '[E2E]17池三条件全不命中可自动出池', 'AA+', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_013', '[E2E]非认可机构低评主体', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'A', 518003000, '99', 'E2E_C014', '[E2E]机构99不在dict_external_rating_agency', 'A', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_014', '[E2E]CRMW创设方3档合规', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA+', 518003000, '2', 'E2E_C015', '[E2E]CRMW 3档不触发提醒', 'AA+', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_015', '[E2E]CRMW创设方3-预警', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA', 518003000, '4', 'E2E_C016', '[E2E]CRMW <3档触发crmw_rule_alert', 'AA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_016', '[E2E]CRMW创设方禁投B', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA', 518003000, '2', 'E2E_C017', '[E2E]创设方B在15池触发四端清退', 'AA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_017', '[E2E]CRMW创设方观察池', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA+', 518003000, '2', 'E2E_C018', '[E2E]创设方在16池触发crmw_rule_alert', 'AA+', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_018', '[E2E]CRMW创设方缺内评', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA', 518003000, '2', 'E2E_C019', '[E2E]缺内评跳过提醒并记日志', 'AA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_019', '[E2E]担保人1档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '2', 'E2E_C020', '[E2E]担保债/强担保测试担保人', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_020', '[E2E]ABS权益人主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA+', 518003000, '4', 'E2E_C021', '[E2E]ABS已确认权益人主体', 'AA+', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_021', '[E2E]观察名单移除测试主体', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA+', 518003000, '2', 'E2E_C022', '[E2E]observer_type为空/移除测试', 'AA+', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_022', '[E2E]不可识别外评主体', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', '--', 518003000, '2', 'E2E_C023', '[E2E]非空但无法识别档位外评', '--', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_023', '[E2E]超一年历史低评主体', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 400 DAY), '%Y%m%d'), '1', 'AA-', 518003000, '2', 'E2E_C024', '[E2E]外评超过1年不计入近一年最低外评', 'AA-', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 400 DAY), '%Y%m%d'), DATE_SUB(CURDATE(), INTERVAL 400 DAY), '0'),
('E2E_RT_024', '[E2E]观察2升3切换主体', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA', 518003000, '2', 'E2E_C025', '[E2E]观察池16先出后入23重点观察', 'AA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_DOWNG', '[E2E]内评2-档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 400 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '2', 'E2E_C004', '[E2E]历史AAA评级供下调测试', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 400 DAY), '%Y%m%d'), DATE_SUB(CURDATE(), INTERVAL 400 DAY), '0');

-- 债券发行人主档
INSERT INTO `wind_cbondissuer` (`object_id`, `s_info_windcode`, `s_info_compname`, `s_info_compcode`, `used`, `s_info_compind_code1`, `s_info_compind_name1`, `s_info_compind_code2`, `s_info_compind_name2`, `s_info_compind_code3`, `s_info_compind_name3`, `s_info_compind_code4`, `s_info_compind_name4`, `s_info_compregaddress`, `s_info_comptype`, `s_info_listcompornot`, `s_info_effective_dt`, `s_info_invalid_dt`, `b_agency_guarantornature`, `is_fin_inst`, `s_info_typecode`, `opdate`, `opmode`) VALUES
('E2E_ISS_E2E_C001', 'E2E_M_GT5_1.IB', '[E2E]内评1档主体有限公司', 'E2E_C001', 1, NULL, '交通运输', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '国有企业', 0, '20200101', NULL, '国有企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C002', NULL, '[E2E]内评2+档主体有限公司', 'E2E_C002', 1, NULL, '能源', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '国有企业', 0, '20200101', NULL, '国有企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C003', NULL, '[E2E]内评2档主体有限公司', 'E2E_C003', 1, NULL, '公用事业', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '国有企业', 0, '20200101', NULL, '国有企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C004', NULL, '[E2E]内评2-档主体有限公司', 'E2E_C004', 1, NULL, '城投', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '地方国有企业', 0, '20200101', NULL, '地方国有企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C005', NULL, '[E2E]内评3+档主体有限公司', 'E2E_C005', 1, NULL, '制造业', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '民营企业', 0, '20200101', NULL, '民营企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C006', NULL, '[E2E]内评3档主体有限公司', 'E2E_C006', 1, NULL, '建筑', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '地方国有企业', 0, '20200101', NULL, '地方国有企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C007', NULL, '[E2E]内评3-档主体有限公司', 'E2E_C007', 1, NULL, '房地产', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '民营企业', 0, '20200101', NULL, '民营企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C008', NULL, '[E2E]内评4档主体有限公司', 'E2E_C008', 1, NULL, '综合', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '民营企业', 0, '20200101', NULL, '民营企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C009', NULL, '[E2E]观察池主体有限公司', 'E2E_C009', 1, NULL, '制造业', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '国有企业', 0, '20200101', NULL, '国有企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C010', NULL, '[E2E]禁投库主体A有限公司', 'E2E_C010', 1, NULL, '房地产', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '民营企业', 0, '20200101', NULL, '民营企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C011', NULL, '[E2E]重点观察主体有限公司', 'E2E_C011', 1, NULL, '能源', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '民营企业', 0, '20200101', NULL, '民营企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C012', NULL, '[E2E]黑名单出池AA+主体', 'E2E_C012', 1, NULL, '交通运输', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '国有企业', 0, '20200101', NULL, '国有企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C013', NULL, '[E2E]黑名单无外评留池主体', 'E2E_C013', 1, NULL, '综合', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '国有企业', 0, '20200101', NULL, '国有企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C014', NULL, '[E2E]非认可机构低评主体', 'E2E_C014', 1, NULL, '制造', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '民营企业', 0, '20200101', NULL, '民营企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C015', NULL, '[E2E]CRMW创设方3档合规', 'E2E_C015', 1, NULL, '金融', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '国有企业', 0, '20200101', NULL, '国有企业', 1, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C016', NULL, '[E2E]CRMW创设方3-预警', 'E2E_C016', 1, NULL, '金融', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '民营企业', 0, '20200101', NULL, '民营企业', 1, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C017', NULL, '[E2E]CRMW创设方禁投B', 'E2E_C017', 1, NULL, '金融', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '民营企业', 0, '20200101', NULL, '民营企业', 1, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C018', NULL, '[E2E]CRMW创设方观察池', 'E2E_C018', 1, NULL, '金融', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '国有企业', 0, '20200101', NULL, '国有企业', 1, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C019', NULL, '[E2E]CRMW创设方缺内评', 'E2E_C019', 1, NULL, '金融', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '国有企业', 0, '20200101', NULL, '国有企业', 1, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C020', NULL, '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, NULL, '金融', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '国有企业', 0, '20200101', NULL, '国有企业', 1, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C021', NULL, '[E2E]ABS权益人主体有限公司', 'E2E_C021', 1, NULL, '资产管理', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '国有企业', 0, '20200101', NULL, '国有企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C022', NULL, '[E2E]观察名单移除测试主体', 'E2E_C022', 1, NULL, '制造', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '国有企业', 0, '20200101', NULL, '国有企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C023', NULL, '[E2E]不可识别外评主体', 'E2E_C023', 1, NULL, '制造', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '民营企业', 0, '20200101', NULL, '民营企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C024', NULL, '[E2E]超一年历史低评主体', 'E2E_C024', 1, NULL, '制造', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '国有企业', 0, '20200101', NULL, '国有企业', 0, NULL, CURDATE(), '0'),
('E2E_ISS_E2E_C025', NULL, '[E2E]观察2升3切换主体', 'E2E_C025', 1, NULL, '能源', NULL, NULL, NULL, NULL, NULL, NULL, '南京市', '国有企业', 0, '20200101', NULL, '国有企业', 0, NULL, CURDATE(), '0');

-- 同券跨市场多码组（ISIN=CNE2E0000001：IB/SH/SZ退市）
INSERT INTO `wind_windcustomcode` (`OBJECT_ID`, `S_INFO_WINDCODE`, `S_INFO_ASHARECODE`, `S_INFO_COMPCODE`, `S_INFO_SECURITIESTYPES`, `S_INFO_SECTYPENAME`, `S_INFO_COUNTRYNAME`, `S_INFO_COUNTRYCODE`, `S_INFO_EXCHMARKETNAME`, `S_INFO_EXCHMARKET`, `CRNCY_NAME`, `CRNCY_CODE`, `S_INFO_ISINCODE`, `S_INFO_CODE`, `S_INFO_NAME`, `EXCHMARKET`, `SECURITY_STATUS`, `S_INFO_ORG_CODE`, `S_INFO_TYPECODE`, `S_INFO_MIN_PRICE_CHG_UNIT`, `S_INFO_LOT_SIZE`, `S_INFO_ENAME`, `TRADING_HOURS_CODE`, `S_INFO_SECTYPEBCODE`, `S_INFO_SECTYPESCODE`, `S_INFO_PINYIN`, `OPDATE`, `OPMODE`) VALUES
('E2E_WCC_001', 'E2E_MULTI_01.IB', 'E2E_SM1', 'E2E_C001', 'Q', '企债', '中国', 'CN', '银行间', 'IB', '人民币元', 'CNY', 'CNE2E0000001', 'E2E_MULTI_01', '[E2E]跨市场同券-IB', 'NIB', 101001000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, CURDATE(), '0'),
('E2E_WCC_002', 'E2E_MULTI_01.SH', 'E2E_SM1', 'E2E_C001', 'Q', '企债', '中国', 'CN', '上交所', 'SH', '人民币元', 'CNY', 'CNE2E0000001', 'E2E_MULTI_01', '[E2E]跨市场同券-SH', 'SSE', 101001000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, CURDATE(), '0'),
('E2E_WCC_003', 'E2E_MULTI_01.SZ', 'E2E_SM1', 'E2E_C001', 'Q', '企债', '中国', 'CN', '深交所', 'SZ', '人民币元', 'CNY', 'CNE2E0000001', 'E2E_MULTI_01', '[E2E]跨市场同券-SZ退市', 'SZSE', 101002000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, CURDATE(), '0');

-- Wind 代码变更同步（任务12：同日多条取最新 / 相同码 / 主档缺失）
INSERT INTO `wind_cbondchangewindcode` (`OBJECT_ID`, `S_INFO_WINDCODE`, `S_INFO_OLDWINDCODE`, `S_INFO_NEWWINDCODE`, `CHANGE_DATE`, `SEC_ID`, `OPDATE`, `OPMODE`) VALUES
('E2E_WCH_001', 'E2E_WCH_NEW.IB', 'E2E_WCH_OLD.IB', 'E2E_WCH_MID.IB', DATE_FORMAT(CURDATE(), '%Y%m%d'), 'E2E_SWCH1', DATE_FORMAT(DATE_SUB(NOW(), INTERVAL 2 HOUR), '%Y-%m-%d %H:%i:%s'), '0'),
('E2E_WCH_002', 'E2E_WCH_NEW.IB', 'E2E_WCH_MID.IB', 'E2E_WCH_NEW.IB', DATE_FORMAT(CURDATE(), '%Y%m%d'), 'E2E_SWCH1', DATE_FORMAT(NOW(), '%Y-%m-%d %H:%i:%s'), '0'),
('E2E_WCH_003', 'E2E_M_LE1_1.IB', 'E2E_M_LE1_1.IB', 'E2E_M_LE1_1.IB', DATE_FORMAT(CURDATE(), '%Y%m%d'), 'E2E_SLE11', DATE_FORMAT(NOW(), '%Y-%m-%d %H:%i:%s'), '0'),
('E2E_WCH_004', 'E2E_MISS_NEW.IB', 'E2E_MISS_OLD.IB', 'E2E_MISS_NEW.IB', DATE_FORMAT(CURDATE(), '%Y%m%d'), 'E2E_SMISS', DATE_FORMAT(NOW(), '%Y-%m-%d %H:%i:%s'), '0');

-- 财务指标（3年1期完整4期，对齐 SecurityPoolAdjustService.queryIssuerFinancialList 15项字段）：城投 E2E_C004 + 产业 E2E_C005
INSERT INTO `wind_companyfinancial` (`COMPANYCODE`, `REPORTDATE`, `TOT_ASSETS`, `SHAREHOLDER_EQUITY`, `DEBT_ASSETS_RATIO`, `TOT_REV`, `NET_PROFIT`, `NET_CASH_OPER`, `NET_CASH_INV`, `INT_DEBT`, `EBITDA`, `DEBT_TO_EBITDA`, `EXP_TO_EBITDA`, `ROE`, `GRP`, `GENERAL_BUDGET_REV`, `GENERAL_BUDGET_EXP`, `PROVINCE`, `CITY`, `ts`) VALUES
('E2E_C004', 20231231, 7600000, 3192000, 58.0, 1080000, 152000, 210000, -185000, 3750000, 540000, 6.94, 0.31, 4.76, 31000000, 1320000, 1610000, '江苏省', '南京市', NOW()),
('E2E_C004', 20241231, 8050000, 3364900, 58.2, 1140000, 166000, 228000, -192000, 3980000, 580000, 6.86, 0.30, 4.93, 33200000, 1410000, 1705000, '江苏省', '南京市', NOW()),
('E2E_C004', 20251231, 8500000, 3527500, 58.5, 1200000, 180000, 245000, -205000, 4200000, 620000, 6.77, 0.29, 5.10, 35000000, 1500000, 1800000, '江苏省', '南京市', NOW()),
('E2E_C004', 20260930, 8820000, 3633840, 58.8, 945000, 142000, 186000, -152000, 4360000, 495000, 8.81, 0.28, 3.91, 27400000, 1180000, 1390000, '江苏省', '南京市', NOW()),
('E2E_C005', 20231231, 3650000, 1715500, 53.0, 2250000, 245000, 320000, -210000, 1420000, 425000, 3.34, 0.14, 14.28, NULL, NULL, NULL, '江苏省', '苏州市', NOW()),
('E2E_C005', 20241231, 3920000, 1862000, 52.5, 2420000, 278000, 356000, -225000, 1510000, 468000, 3.23, 0.13, 14.93, NULL, NULL, NULL, '江苏省', '苏州市', NOW()),
('E2E_C005', 20251231, 4200000, 2011800, 52.1, 2600000, 310000, 392000, -240000, 1600000, 510000, 3.14, 0.12, 15.41, NULL, NULL, NULL, '江苏省', '苏州市', NOW()),
('E2E_C005', 20260930, 4380000, 2111160, 51.8, 2050000, 248000, 312000, -178000, 1640000, 408000, 4.02, 0.11, 11.75, NULL, NULL, NULL, '江苏省', '苏州市', NOW());

-- ==== ODS补齐段 ====
-- 补齐黑名单单条件主体 & ABS 多关联主体
INSERT INTO `wind_compintroduction` (`COMP_ID`, `COMP_NAME`, `COMP_SNAME`, `PROVINCE`, `CITY`, `CURRENCYCODE`, `COMP_PROPERTY`, `COUNTRY`, `IS_LISTED`, `OPDATE`, `OPMODE`) VALUES
('E2E_C026', '[E2E]黑名单仅命中15池主体', 'E2E仅15', '江苏省', '南京市', 'CNY', '国有企业', '中国', '0', CURDATE(), '0'),
('E2E_C027', '[E2E]黑名单仅命中23池主体', 'E2E仅23', '江苏省', '南京市', 'CNY', '国有企业', '中国', '0', CURDATE(), '0'),
('E2E_C028', '[E2E]黑名单仅命中AA-主体', 'E2E仅AA-', '江苏省', '南京市', 'CNY', '民营企业', '中国', '0', CURDATE(), '0'),
('E2E_C029', '[E2E]ABS多关联差额承诺人', 'E2E差额人', '江苏省', '南京市', 'CNY', '国有企业', '中国', '0', CURDATE(), '0'),
('E2E_C030', '[E2E]ABS多关联债务主体', 'E2E债务人', '江苏省', '南京市', 'CNY', '国有企业', '中国', '0', CURDATE(), '0');

-- 补齐其余 12 家认可机构(3/6/7/13/19/20/21/24/26/27/30/32)及黑名单单条件外评
INSERT INTO `wind_cbondissuerrating` (`object_id`, `s_info_compname`, `ann_dt`, `b_rate_style`, `b_info_creditrating`, `b_rate_ratingoutlook`, `b_info_creditratingagency`, `s_info_compcode`, `b_info_creditratingexplain`, `b_info_precreditrating`, `b_creditratingchange`, `b_info_issuerratetype`, `ann_dt2`, `opdate`, `opmode`) VALUES
('E2E_RT_AG3', '[E2E]内评1档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '3', 'E2E_C001', '[E2E]认可机构3', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_AG6', '[E2E]内评1档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '6', 'E2E_C001', '[E2E]认可机构6', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_AG7', '[E2E]内评1档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '7', 'E2E_C001', '[E2E]认可机构7', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_AG13', '[E2E]内评1档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '13', 'E2E_C001', '[E2E]认可机构13', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_AG19', '[E2E]内评1档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '19', 'E2E_C001', '[E2E]认可机构19', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_AG20', '[E2E]内评1档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '20', 'E2E_C001', '[E2E]认可机构20', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_AG21', '[E2E]内评1档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '21', 'E2E_C001', '[E2E]认可机构21', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_AG24', '[E2E]内评1档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '24', 'E2E_C001', '[E2E]认可机构24', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_AG26', '[E2E]内评1档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '26', 'E2E_C001', '[E2E]认可机构26', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_AG27', '[E2E]内评1档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '27', 'E2E_C001', '[E2E]认可机构27', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_AG30', '[E2E]内评1档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '30', 'E2E_C001', '[E2E]认可机构30', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_AG32', '[E2E]内评1档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AAA', 518003000, '32', 'E2E_C001', '[E2E]认可机构32', 'AAA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_C028', '[E2E]黑名单仅命中AA-主体', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA-', 518003000, '2', 'E2E_C028', '[E2E]黑名单仅命中AA-', 'AA-', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_C026', '[E2E]黑名单仅命中15池主体', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA+', 518003000, '2', 'E2E_C026', '[E2E]仅命中15池(外评AA+)', 'AA+', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_C027', '[E2E]黑名单仅命中23池主体', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), '1', 'AA+', 518003000, '2', 'E2E_C027', '[E2E]仅命中23池(外评AA+)', 'AA+', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '%Y%m%d'), CURDATE(), '0');

-- 补齐 Wind 重复事件/已转正样本(ALREADY_COMPLETED)
INSERT INTO `wind_cbondchangewindcode` (`OBJECT_ID`, `S_INFO_WINDCODE`, `S_INFO_OLDWINDCODE`, `S_INFO_NEWWINDCODE`, `CHANGE_DATE`, `SEC_ID`, `OPDATE`, `OPMODE`) VALUES
('E2E_WCH_DUP', 'E2E_M_GT5_1.IB', 'E2E_WCH_DUP_OLD.IB', 'E2E_M_GT5_1.IB', DATE_FORMAT(CURDATE(), '%Y%m%d'), 'E2E_SGT51', DATE_FORMAT(NOW(), '%Y-%m-%d %H:%i:%s'), '0');

-- ==== SPV补齐段 ====
INSERT INTO `wind_compintroduction` (`COMP_ID`, `COMP_NAME`, `COMP_SNAME`, `PROVINCE`, `CITY`, `CURRENCYCODE`, `COMP_PROPERTY`, `COUNTRY`, `IS_LISTED`, `OPDATE`, `OPMODE`) VALUES
('E2E_SPV01', '[E2E]ABS专项计划管理人A', 'E2E管理人A', '上海市', '上海市', 'CNY', '国有企业', '中国', '0', CURDATE(), '0'),
('E2E_SPV02', '[E2E]ABS专项计划管理人B', 'E2E管理人B', '北京市', '北京市', 'CNY', '国有企业', '中国', '0', CURDATE(), '0');

-- ==== 临时码补齐01 ====
-- Wind 同一 SEC_ID 最新日期存在不同变更冲突（同日同OPDATE两个不同新码）
INSERT INTO `wind_cbondchangewindcode` (`OBJECT_ID`, `S_INFO_WINDCODE`, `S_INFO_OLDWINDCODE`, `S_INFO_NEWWINDCODE`, `CHANGE_DATE`, `SEC_ID`, `OPDATE`, `OPMODE`) VALUES
('E2E_WCH_CF1', 'E2E_WCH_CF_A.IB', 'E2E_WCH_CF_OLD.IB', 'E2E_WCH_CF_A.IB', DATE_FORMAT(CURDATE(), '%Y%m%d'), 'E2E_SWCF', CONCAT(DATE_FORMAT(CURDATE(), '%Y-%m-%d'), ' 10:00:00'), '0'),
('E2E_WCH_CF2', 'E2E_WCH_CF_B.IB', 'E2E_WCH_CF_OLD.IB', 'E2E_WCH_CF_B.IB', DATE_FORMAT(CURDATE(), '%Y%m%d'), 'E2E_SWCF', CONCAT(DATE_FORMAT(CURDATE(), '%Y-%m-%d'), ' 10:00:00'), '0');

-- ==== 跨市场专项补齐01 ====
-- 覆盖：重复映射 / 旧不支持市场编码(IB) / 关联券主档缺失 / 同市场多码 / 排除市场(JWCW)
INSERT INTO `wind_windcustomcode` (`OBJECT_ID`, `S_INFO_WINDCODE`, `S_INFO_ASHARECODE`, `S_INFO_COMPCODE`, `S_INFO_SECURITIESTYPES`, `S_INFO_SECTYPENAME`, `S_INFO_COUNTRYNAME`, `S_INFO_COUNTRYCODE`, `S_INFO_EXCHMARKETNAME`, `S_INFO_EXCHMARKET`, `CRNCY_NAME`, `CRNCY_CODE`, `S_INFO_ISINCODE`, `S_INFO_CODE`, `S_INFO_NAME`, `EXCHMARKET`, `SECURITY_STATUS`, `OPDATE`, `OPMODE`) VALUES
('E2E_WCC_DUP1', 'E2E_MKT_DUP.IB', 'E2E_SMDP', 'E2E_C001', 'Q', '企债', '中国', 'CN', '银行间', 'IB', '人民币元', 'CNY', 'CNE2E0000010', 'E2E_MKT_DUP', '[E2E]重复映射-NIB', 'NIB', 101001000, CURDATE(), '0'),
('E2E_WCC_DUP2', 'E2E_MKT_DUP.IB', 'E2E_SMDP', 'E2E_C001', 'Q', '企债', '中国', 'CN', '上交所', 'SH', '人民币元', 'CNY', 'CNE2E0000010', 'E2E_MKT_DUP', '[E2E]重复映射-SSE', 'SSE', 101001000, CURDATE(), '0'),
('E2E_WCC_BAD', 'E2E_MKT_BAD.IB', 'E2E_SMBD', 'E2E_C001', 'Q', '企债', '中国', 'CN', '旧银行间', 'IB', '人民币元', 'CNY', 'CNE2E0000011', 'E2E_MKT_BAD', '[E2E]不支持旧码IB', 'IB', 101001000, CURDATE(), '0'),
('E2E_WCC_MS1', 'E2E_MM_OK.IB', 'E2E_SMMS', 'E2E_C001', 'Q', '企债', '中国', 'CN', '银行间', 'IB', '人民币元', 'CNY', 'CNE2E0000002', 'E2E_MM_OK', '[E2E]关联主档缺失-主', 'NIB', 101001000, CURDATE(), '0'),
('E2E_WCC_MS2', 'E2E_MM_NO.SH', 'E2E_SMMS', 'E2E_C001', 'Q', '企债', '中国', 'CN', '上交所', 'SH', '人民币元', 'CNY', 'CNE2E0000002', 'E2E_MM_NO', '[E2E]关联主档缺失-缺', 'SSE', 101001000, CURDATE(), '0'),
('E2E_WCC_SM1', 'E2E_SAME_A.SH', 'E2E_SMSM', 'E2E_C001', 'Q', '企债', '中国', 'CN', '上交所', 'SH', '人民币元', 'CNY', 'CNE2E0000003', 'E2E_SAME_A', '[E2E]同市场多码A', 'SSE', 101001000, CURDATE(), '0'),
('E2E_WCC_SM2', 'E2E_SAME_B.SH', 'E2E_SMSM', 'E2E_C001', 'Q', '企债', '中国', 'CN', '上交所', 'SH', '人民币元', 'CNY', 'CNE2E0000003', 'E2E_SAME_B', '[E2E]同市场多码B', 'SSE', 101001000, CURDATE(), '0'),
('E2E_WCC_EX1', 'E2E_EXCL_N.IB', 'E2E_SMEX', 'E2E_C001', 'Q', '企债', '中国', 'CN', '银行间', 'IB', '人民币元', 'CNY', 'CNE2E0000004', 'E2E_EXCL_N', '[E2E]排除市场-NIB', 'NIB', 101001000, CURDATE(), '0'),
('E2E_WCC_EX2', 'E2E_EXCL_J.JW', 'E2E_SMEX', 'E2E_C001', 'Q', '企债', '中国', 'CN', '境外', 'JW', '美元', 'USD', 'CNE2E0000004', 'E2E_EXCL_J', '[E2E]排除市场-JWCW', 'JWCW', 101001000, CURDATE(), '0');

-- ==== ABS专项补齐01 ====
-- 补齐 AbsPoolReconcileMapper / AbsIdentityMapper 强依赖的四类 s_info_typecode 关系：
-- 115004000=担保人 / 115203000=差额支付承诺人 / 115200000=债务主体 / 115201000=原始权益人
INSERT INTO `wind_cbondissuer` (`object_id`, `s_info_windcode`, `s_info_compname`, `s_info_compcode`, `used`, `s_info_compind_name1`, `s_info_compregaddress`, `s_info_comptype`, `s_info_listcompornot`, `s_info_effective_dt`, `b_agency_guarantornature`, `is_fin_inst`, `s_info_typecode`, `opdate`, `opmode`) VALUES
('E2E_ABSI_01', 'E2E_ABS_UNC.IB', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_ABSI_02', 'E2E_ABS_UNC.IB', '[E2E]ABS多关联差额承诺人', 'E2E_C029', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115203000, CURDATE(), '0'),
('E2E_ABSI_03', 'E2E_ABS_UNC.IB', '[E2E]ABS多关联债务主体', 'E2E_C030', 1, '制造', '南京市', '国有企业', 0, '20200101', '国有企业', 0, 115200000, CURDATE(), '0'),
('E2E_ABSI_04', 'E2E_ABS_UNC.IB', '[E2E]ABS权益人主体有限公司', 'E2E_C021', 1, '资产管理', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115201000, CURDATE(), '0'),
('E2E_ABSI_05', 'E2E_ABS_MULTI.IB', '[E2E]禁投库主体A有限公司', 'E2E_C010', 1, '房地产', '南京市', '民营企业', 0, '20200101', '民营企业', 0, 115004000, CURDATE(), '0'),
('E2E_ABSI_06', 'E2E_ABS_MULTI.IB', '[E2E]禁投库主体A有限公司', 'E2E_C010', 1, '房地产', '南京市', '民营企业', 0, '20200101', '民营企业', 0, 115201000, CURDATE(), '0'),
('E2E_ABSI_07', 'E2E_ABS_MULTI.IB', '[E2E]ABS多关联差额承诺人', 'E2E_C029', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115203000, CURDATE(), '0'),
('E2E_ABSI_08', 'E2E_ABS_MULTI.IB', '[E2E]ABS多关联债务主体', 'E2E_C030', 1, '制造', '南京市', '国有企业', 0, '20200101', '国有企业', 0, 115200000, CURDATE(), '0'),
('E2E_ABSI_09', 'E2E_ABS_OK.IB', '[E2E]ABS权益人主体有限公司', 'E2E_C021', 1, '资产管理', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115201000, CURDATE(), '0'),
('E2E_ABSI_10', 'E2E_SP_OV_ABS_GU.IB', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_ABSI_11', 'E2E_ABS_FBD.IB', '[E2E]禁投库主体A有限公司', 'E2E_C010', 1, '房地产', '南京市', '民营企业', 0, '20200101', '民营企业', 0, 115201000, CURDATE(), '0');

-- ==== 担保债专项补齐01（ais_inv_ods）====
-- 1) 新增 2 个评级下调专用主体（不污染 E2E_C001~C030）：E2E_C031=担保人已下调，E2E_C032=发行人已下调
INSERT INTO `wind_compintroduction` (`COMP_ID`, `COMP_NAME`, `COMP_SNAME`, `PROVINCE`, `CITY`, `ADDRESS`, `REGCAPITAL`, `CURRENCYCODE`, `FOUNDDATE`, `COMP_TYPE`, `COMP_PROPERTY`, `COUNTRY`, `COMPANY_TYPE`, `S_INFO_TOTALEMPLOYEES`, `IS_LISTED`, `IS_REGISTERED`, `OPDATE`, `OPMODE`) VALUES
('E2E_C031', '[E2E]担保人评级下调主体有限公司', 'E2E担下调', '江苏省', '南京市', '[E2E]测试地址-E2E_C031', 100000, 'CNY', '20100101', '有限责任公司', '国有企业', '中国', '企业', 1000, '0', '1', CURDATE(), '0'),
('E2E_C032', '[E2E]发行人评级下调主体有限公司', 'E2E发下调', '江苏省', '南京市', '[E2E]测试地址-E2E_C032', 100000, 'CNY', '20100101', '有限责任公司', '民营企业', '中国', '企业', 1000, '0', '1', CURDATE(), '0');

INSERT INTO `wind_cbondissuerrating` (`object_id`, `s_info_compname`, `ann_dt`, `b_rate_style`, `b_info_creditrating`, `b_rate_ratingoutlook`, `b_info_creditratingagency`, `s_info_compcode`, `b_info_creditratingexplain`, `b_info_precreditrating`, `b_creditratingchange`, `b_info_issuerratetype`, `ann_dt2`, `opdate`, `opmode`) VALUES
('E2E_RT_C031', '[E2E]担保人评级下调主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 5 DAY), '%Y%m%d'), '1', 'AA', 518001000, '2', 'E2E_C031', '[E2E]担保人AA+下调至AA', 'AA+', '下调', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 5 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_C032', '[E2E]发行人评级下调主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 5 DAY), '%Y%m%d'), '1', 'A+', 518001000, '2', 'E2E_C032', '[E2E]发行人AA下调至A+', 'AA', '下调', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 5 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_TIE1', '[E2E]内评2档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 8 DAY), '%Y%m%d'), '1', 'AA', 518003000, '2', 'E2E_C003', '[E2E]同日多机构平局-机构2=AA', 'AA', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 8 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_TIE2', '[E2E]内评2档主体有限公司', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 8 DAY), '%Y%m%d'), '1', 'AA-', 518003000, '4', 'E2E_C003', '[E2E]同日多机构平局-机构4=AA-', 'AA-', '维持', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 8 DAY), '%Y%m%d'), CURDATE(), '0'),
('E2E_RT_LOW1', '[E2E]黑名单仅命中AA-主体', DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 15 DAY), '%Y%m%d'), '1', 'CCC', 518002000, '2', 'E2E_C028', '[E2E]低评违约级CCC测试样本', 'B', '下调', 536001001, DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 15 DAY), '%Y%m%d'), CURDATE(), '0');

-- 2) 补齐全部非 ABS 担保债 + ABS+担保原始权益人 + 新增担保债的 wind_cbondissuer 关系
INSERT INTO `wind_cbondissuer` (`object_id`, `s_info_windcode`, `s_info_compname`, `s_info_compcode`, `used`, `s_info_compind_name1`, `s_info_compregaddress`, `s_info_comptype`, `s_info_listcompornot`, `s_info_effective_dt`, `b_agency_guarantornature`, `is_fin_inst`, `s_info_typecode`, `opdate`, `opmode`) VALUES
('E2E_GUAI_01', 'E2E_SP_GUA1.IB', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_GUAI_02', 'E2E_SP_GUA2.IB', '[E2E]内评2档主体有限公司', 'E2E_C003', 1, '公用事业', '南京市', '国有企业', 0, '20200101', '国有企业', 0, 115004000, CURDATE(), '0'),
('E2E_GUAI_03', 'E2E_SP_OV_YX_GU.IB', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_GUAI_04', 'E2E_SW_SG.IB', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_GUAI_05', 'E2E_ALERT_GUA.IB', '[E2E]内评3-档主体有限公司', 'E2E_C007', 1, '房地产', '南京市', '民营企业', 0, '20200101', '民营企业', 0, 115004000, CURDATE(), '0'),
('E2E_GUAI_06', 'E2E_ALERT_GNO.IB', '[E2E]内评3-档主体有限公司', 'E2E_C007', 1, '房地产', '南京市', '民营企业', 0, '20200101', '民营企业', 0, 115004000, CURDATE(), '0'),
('E2E_GUAI_07', 'E2E_SP_OV_ABS_GU.IB', '[E2E]ABS权益人主体有限公司', 'E2E_C021', 1, '资产管理', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115201000, CURDATE(), '0'),
('E2E_GUAI_08', 'E2E_GUA_MULTI.IB', '[E2E]内评2档主体有限公司', 'E2E_C003', 1, '公用事业', '南京市', '国有企业', 0, '20200101', '国有企业', 0, 115004000, CURDATE(), '0'),
('E2E_GUAI_09', 'E2E_GUA_MULTI.IB', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_GUAI_10', 'E2E_GUA_MULTI.IB', '[E2E]ABS多关联差额承诺人', 'E2E_C029', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115203000, CURDATE(), '0'),
('E2E_GUAI_11', 'E2E_GUA_WK.IB', '[E2E]内评4档主体有限公司', 'E2E_C008', 1, '综合', '南京市', '民营企业', 0, '20200101', '民营企业', 0, 115004000, CURDATE(), '0'),
('E2E_GUAI_12', 'E2E_GUA_NOG.IB', '[E2E]CRMW创设方缺内评', 'E2E_C019', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_GUAI_13', 'E2E_GUA_OV_CJ.IB', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_GUAI_14', 'E2E_GUA_OV_PV.IB', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_GUAI_15', 'E2E_GUA_OV_ALL.IB', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_GUAI_16', 'E2E_SG_FBD.IB', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_GUAI_17', 'E2E_SG_IN23.IB', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_GUAI_18', 'E2E_GUA_SNAP_D.IB', '[E2E]内评2档主体有限公司', 'E2E_C003', 1, '公用事业', '南京市', '国有企业', 0, '20200101', '国有企业', 0, 115004000, CURDATE(), '0'),
('E2E_GUAI_19', 'E2E_GUA_SNAP_E.IB', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_GUAI_20', 'E2E_GUA_SNAP_M.IB', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_GUAI_21', 'E2E_GUA_SNAP_M.IB', '[E2E]内评2档主体有限公司', 'E2E_C003', 1, '公用事业', '南京市', '国有企业', 0, '20200101', '国有企业', 0, 115004000, CURDATE(), '0'),
('E2E_GUAI_22', 'E2E_GUA_SNAP_N.IB', '[E2E]CRMW创设方缺内评', 'E2E_C019', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_GUAI_23', 'E2E_GUA_DN1.IB', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_GUAI_24', 'E2E_GUA_DN2.IB', '[E2E]担保人评级下调主体有限公司', 'E2E_C031', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0'),
('E2E_GUAI_25', NULL, '[E2E]担保人评级下调主体有限公司', 'E2E_C031', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, NULL, CURDATE(), '0'),
('E2E_GUAI_26', NULL, '[E2E]发行人评级下调主体有限公司', 'E2E_C032', 1, '制造', '南京市', '民营企业', 0, '20200101', '民营企业', 0, NULL, CURDATE(), '0');

-- ==== 永续债专项补齐01（ais_inv_ods）====
INSERT INTO `wind_cbondissuer` (`object_id`, `s_info_windcode`, `s_info_compname`, `s_info_compcode`, `used`, `s_info_compind_name1`, `s_info_compregaddress`, `s_info_comptype`, `s_info_listcompornot`, `s_info_effective_dt`, `b_agency_guarantornature`, `is_fin_inst`, `s_info_typecode`, `opdate`, `opmode`) VALUES
('E2E_YXI_01', 'E2E_YX_ABS.IB', '[E2E]ABS权益人主体有限公司', 'E2E_C021', 1, '资产管理', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115201000, CURDATE(), '0');

-- ==== 次级债专项补齐01（ais_inv_ods）====
INSERT INTO `wind_cbondissuer` (`object_id`, `s_info_windcode`, `s_info_compname`, `s_info_compcode`, `used`, `s_info_compind_name1`, `s_info_compregaddress`, `s_info_comptype`, `s_info_listcompornot`, `s_info_effective_dt`, `b_agency_guarantornature`, `is_fin_inst`, `s_info_typecode`, `opdate`, `opmode`) VALUES
('E2E_CJI_01', 'E2E_CJ_ABS.IB', '[E2E]ABS权益人主体有限公司', 'E2E_C021', 1, '资产管理', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115201000, CURDATE(), '0');

-- ==== 私募债专项补齐01（ais_inv_ods）====
INSERT INTO `wind_cbondissuer` (`object_id`, `s_info_windcode`, `s_info_compname`, `s_info_compcode`, `used`, `s_info_compind_name1`, `s_info_compregaddress`, `s_info_comptype`, `s_info_listcompornot`, `s_info_effective_dt`, `b_agency_guarantornature`, `is_fin_inst`, `s_info_typecode`, `opdate`, `opmode`) VALUES
('E2E_PVI_01', 'E2E_SP_OV_ABS_PV.IB', '[E2E]ABS权益人主体有限公司', 'E2E_C021', 1, '资产管理', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115201000, CURDATE(), '0');

-- ==== 含权债专项补齐01（ais_inv_ods）====
INSERT INTO `wind_cbondissuer` (`object_id`, `s_info_windcode`, `s_info_compname`, `s_info_compcode`, `used`, `s_info_compind_name1`, `s_info_compregaddress`, `s_info_comptype`, `s_info_listcompornot`, `s_info_effective_dt`, `b_agency_guarantornature`, `is_fin_inst`, `s_info_typecode`, `opdate`, `opmode`) VALUES
('E2E_IRI_01', 'E2E_IR_GUA.IB', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0');

-- ==== 特殊债11类核对补齐01（保留 E2E_ABS_MIS.IB 缺关系夹具，仅补 E2E_T14.IB 1档关联权益人）====
INSERT INTO `wind_cbondissuer` (`object_id`, `s_info_windcode`, `s_info_compname`, `s_info_compcode`, `used`, `s_info_compind_name1`, `s_info_compregaddress`, `s_info_comptype`, `s_info_listcompornot`, `s_info_effective_dt`, `b_agency_guarantornature`, `is_fin_inst`, `s_info_typecode`, `opdate`, `opmode`) VALUES
('E2E_ABS1_01', 'E2E_T14.IB', '[E2E]内评1档主体有限公司', 'E2E_C001', 1, '交通运输', '南京市', '国有企业', 0, '20200101', '国有企业', 0, 115201000, CURDATE(), '0');

-- ==== ABS终审与联动专项补齐01（ais_inv_ods）====
-- ABS权益人 E2E_C021 / E2E_C030 完整 3年1期财务数据（20231231~20260930）
INSERT INTO `wind_companyfinancial` (`COMPANYCODE`, `REPORTDATE`, `TOT_ASSETS`, `SHAREHOLDER_EQUITY`, `DEBT_ASSETS_RATIO`, `TOT_REV`, `NET_PROFIT`, `NET_CASH_OPER`, `NET_CASH_INV`, `INT_DEBT`, `EBITDA`, `DEBT_TO_EBITDA`, `EXP_TO_EBITDA`, `ROE`, `GRP`, `GENERAL_BUDGET_REV`, `GENERAL_BUDGET_EXP`, `PROVINCE`, `CITY`, `ts`) VALUES
('E2E_C021', 20231231, 5200000, 2184000, 58.0, 960000, 138000, 185000, -140000, 2350000, 390000, 6.03, 0.25, 6.32, NULL, NULL, NULL, '江苏省', '南京市', NOW()),
('E2E_C021', 20241231, 5580000, 2371500, 57.5, 1020000, 152000, 202000, -152000, 2480000, 425000, 5.84, 0.24, 6.41, NULL, NULL, NULL, '江苏省', '南京市', NOW()),
('E2E_C021', 20251231, 5950000, 2558500, 57.0, 1090000, 168000, 224000, -165000, 2600000, 462000, 5.63, 0.22, 6.57, NULL, NULL, NULL, '江苏省', '南京市', NOW()),
('E2E_C021', 20260930, 6180000, 2682120, 56.6, 845000, 131000, 174000, -122000, 2680000, 365000, 7.34, 0.21, 4.88, NULL, NULL, NULL, '江苏省', '南京市', NOW()),
('E2E_C030', 20231231, 4100000, 1640000, 60.0, 780000, 98000, 132000, -108000, 1980000, 295000, 6.71, 0.29, 5.98, NULL, NULL, NULL, '江苏省', '无锡市', NOW()),
('E2E_C030', 20241231, 4350000, 1761750, 59.5, 835000, 109000, 146000, -115000, 2060000, 322000, 6.40, 0.28, 6.19, NULL, NULL, NULL, '江苏省', '无锡市', NOW()),
('E2E_C030', 20251231, 4620000, 1894200, 59.0, 895000, 121000, 162000, -128000, 2150000, 351000, 6.13, 0.26, 6.39, NULL, NULL, NULL, '江苏省', '无锡市', NOW()),
('E2E_C030', 20260930, 4790000, 1987850, 58.5, 692000, 95000, 128000, -96000, 2210000, 278000, 7.95, 0.25, 4.78, NULL, NULL, NULL, '江苏省', '无锡市', NOW());

-- ABS 锁字段样本 / 自动出池样本 / 在池主体未确认匹配样本的权益人关联
INSERT INTO `wind_cbondissuer` (`object_id`, `s_info_windcode`, `s_info_compname`, `s_info_compcode`, `used`, `s_info_compind_name1`, `s_info_compregaddress`, `s_info_comptype`, `s_info_listcompornot`, `s_info_effective_dt`, `b_agency_guarantornature`, `is_fin_inst`, `s_info_typecode`, `opdate`, `opmode`) VALUES
('E2E_ABSL_01', 'E2E_ABS_LOCK.IB', '[E2E]ABS权益人主体有限公司', 'E2E_C021', 1, '资产管理', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115201000, CURDATE(), '0'),
('E2E_ABSO_01', 'E2E_ABS_AUTO_OUT.IB', '[E2E]内评1档主体有限公司', 'E2E_C001', 1, '交通运输', '南京市', '国有企业', 0, '20200101', '国有企业', 0, 115201000, CURDATE(), '0'),
('E2E_ABSU_01', 'E2E_ABS_UNC_IN.IB', '[E2E]禁投库主体A有限公司', 'E2E_C010', 1, '制造', '南京市', '民营企业', 0, '20200101', '民营企业', 0, 115201000, CURDATE(), '0');

-- 全项目组合补齐01：ABS+含权 / 境外+ABS / 境外+担保 关系
INSERT INTO `wind_cbondissuer` (`object_id`, `s_info_windcode`, `s_info_compname`, `s_info_compcode`, `used`, `s_info_compind_name1`, `s_info_compregaddress`, `s_info_comptype`, `s_info_listcompornot`, `s_info_effective_dt`, `b_agency_guarantornature`, `is_fin_inst`, `s_info_typecode`, `opdate`, `opmode`) VALUES
('E2E_AIR_01', 'E2E_ABS_IR.IB', '[E2E]ABS权益人主体有限公司', 'E2E_C021', 1, '资产管理', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115201000, CURDATE(), '0'),
('E2E_OAB_01', 'E2E_OFF_ABS.JW', '[E2E]ABS权益人主体有限公司', 'E2E_C021', 1, '资产管理', '香港', '境外', 0, '20200101', '境外', 1, 115201000, CURDATE(), '0'),
('E2E_OGU_01', 'E2E_OFF_GUA.JW', '[E2E]担保人1档主体有限公司', 'E2E_C020', 1, '金融', '南京市', '国有企业', 0, '20200101', '国有企业', 1, 115004000, CURDATE(), '0');

USE `ais_inv_analysis`;
SET NAMES utf8mb4;

-- 清理 ais_inv_analysis 中 E2E 数据
DELETE FROM `v_inv_grade_result` WHERE `windcode` LIKE 'E2E_%';
DELETE FROM `t_inv_grade_result` WHERE `id` BETWEEN 980001 AND 980999;
DELETE FROM `company_observer_view` WHERE `company_code` LIKE 'E2E_%';
DELETE FROM `t_inv_company` WHERE `code` LIKE 'E2E_%' OR `id` BETWEEN 980001 AND 980999;

-- 内部评级系统主体主表
INSERT INTO `t_inv_company` (`id`, `business_scope`, `city_id`, `code`, `country_id`, `county_id`, `description`, `full_name`, `industry_id`, `legaler`, `province_id`, `reg_address`, `reg_capital`, `short_names`, `stock_sty`, `village_id`, `web_site`, `es_type`, `es_index`, `es_score`, `wind_code`, `industry`, `ts`, `fundDate`, `templateId`, `researcher`) VALUES
(980001, '[E2E]业务范围-矩阵1档/强担保/无观察', NULL, 'E2E_C001', 'CN', NULL, '[E2E]矩阵1档/强担保/无观察', '[E2E]内评1档主体有限公司', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E内评1', '未上市', NULL, NULL, 'state_owned', 'AAA', NULL, 'E2E_C001', '交通运输', NOW(), '2010-01-01', '101', 'admin'),
(980002, '[E2E]业务范围-矩阵2+档', NULL, 'E2E_C002', 'CN', NULL, '[E2E]矩阵2+档', '[E2E]内评2+档主体有限公司', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E内评2+', '未上市', NULL, NULL, 'state_owned', 'AAA', NULL, 'E2E_C002', '能源', NOW(), '2010-01-01', '101', 'admin'),
(980003, '[E2E]业务范围-矩阵2档', NULL, 'E2E_C003', 'CN', NULL, '[E2E]矩阵2档', '[E2E]内评2档主体有限公司', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E内评2', '未上市', NULL, NULL, 'state_owned', 'AA+', NULL, 'E2E_C003', '公用事业', NOW(), '2010-01-01', '101', 'admin'),
(980004, '[E2E]业务范围-矩阵2-档/城投财务', NULL, 'E2E_C004', 'CN', NULL, '[E2E]矩阵2-档/城投财务', '[E2E]内评2-档主体有限公司', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E内评2-', '未上市', NULL, NULL, 'city_investment', 'AA+', NULL, 'E2E_C004', '城投', NOW(), '2010-01-01', '101', 'admin'),
(980005, '[E2E]业务范围-矩阵3+档/产业财务', NULL, 'E2E_C005', 'CN', NULL, '[E2E]矩阵3+档/产业财务', '[E2E]内评3+档主体有限公司', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E内评3+', '未上市', NULL, NULL, 'state_owned', 'AA', NULL, 'E2E_C005', '制造业', NOW(), '2010-01-01', '101', 'admin'),
(980006, '[E2E]业务范围-矩阵3档/CRMW刚好3档不告警', NULL, 'E2E_C006', 'CN', NULL, '[E2E]矩阵3档/CRMW刚好3档不告警', '[E2E]内评3档主体有限公司', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E内评3', '未上市', NULL, NULL, 'state_owned', 'AA', NULL, 'E2E_C006', '建筑', NOW(), '2010-01-01', '101', 'admin'),
(980007, '[E2E]业务范围-矩阵3-档/外评AA-', NULL, 'E2E_C007', 'CN', NULL, '[E2E]矩阵3-档/外评AA-', '[E2E]内评3-档主体有限公司', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E内评3-', '未上市', NULL, NULL, 'state_owned', 'AA-', NULL, 'E2E_C007', '房地产', NOW(), '2010-01-01', '101', 'admin'),
(980008, '[E2E]业务范围-矩阵4档/外评低于AA-', NULL, 'E2E_C008', 'CN', NULL, '[E2E]矩阵4档/外评低于AA-', '[E2E]内评4档主体有限公司', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E内评4', '未上市', NULL, NULL, 'state_owned', 'A+', NULL, 'E2E_C008', '综合', NOW(), '2010-01-01', '101', 'admin'),
(980009, '[E2E]业务范围-ais observe_type=2 观察池16', NULL, 'E2E_C009', 'CN', NULL, '[E2E]ais observe_type=2 观察池16', '[E2E]观察池主体有限公司', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E观察主体', '未上市', NULL, NULL, 'state_owned', 'AA+', NULL, 'E2E_C009', '制造业', NOW(), '2010-01-01', '101', 'admin'),
(980010, '[E2E]业务范围-已在15禁投库', NULL, 'E2E_C010', 'CN', NULL, '[E2E]已在15禁投库', '[E2E]禁投库主体A有限公司', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E禁投A', '未上市', NULL, NULL, 'state_owned', 'AA-', NULL, 'E2E_C010', '房地产', NOW(), '2010-01-01', '101', 'admin'),
(980011, '[E2E]业务范围-ais observe_type=3 重点观察23', NULL, 'E2E_C011', 'CN', NULL, '[E2E]ais observe_type=3 重点观察23', '[E2E]重点观察主体有限公司', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E重点观察', '未上市', NULL, NULL, 'state_owned', 'AA+', NULL, 'E2E_C011', '能源', NOW(), '2010-01-01', '101', 'admin'),
(980012, '[E2E]业务范围-17池三条件全不命中可自动出池', NULL, 'E2E_C012', 'CN', NULL, '[E2E]17池三条件全不命中可自动出池', '[E2E]黑名单出池AA+主体', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E黑名单出', '未上市', NULL, NULL, 'state_owned', 'AA+', NULL, 'E2E_C012', '交通运输', NOW(), '2010-01-01', '101', 'admin'),
(980013, '[E2E]业务范围-空评级留池/命中15或23仍可入', NULL, 'E2E_C013', 'CN', NULL, '[E2E]空评级留池/命中15或23仍可入', '[E2E]黑名单无外评留池主体', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E无外评', '未上市', NULL, NULL, 'state_owned', '', NULL, 'E2E_C013', '综合', NOW(), '2010-01-01', '101', 'admin'),
(980014, '[E2E]业务范围-机构99不在dict_external_rating_agency', NULL, 'E2E_C014', 'CN', NULL, '[E2E]机构99不在dict_external_rating_agency', '[E2E]非认可机构低评主体', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E非认可', '未上市', NULL, NULL, 'state_owned', 'A', NULL, 'E2E_C014', '制造', NOW(), '2010-01-01', '101', 'admin'),
(980015, '[E2E]业务范围-CRMW 3档不触发提醒', NULL, 'E2E_C015', 'CN', NULL, '[E2E]CRMW 3档不触发提醒', '[E2E]CRMW创设方3档合规', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E创设3档', '未上市', NULL, NULL, 'state_owned', 'AA+', NULL, 'E2E_C015', '金融', NOW(), '2010-01-01', '101', 'admin'),
(980016, '[E2E]业务范围-CRMW <3档触发crmw_rule_alert', NULL, 'E2E_C016', 'CN', NULL, '[E2E]CRMW <3档触发crmw_rule_alert', '[E2E]CRMW创设方3-预警', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E创设预警', '未上市', NULL, NULL, 'state_owned', 'AA', NULL, 'E2E_C016', '金融', NOW(), '2010-01-01', '101', 'admin'),
(980017, '[E2E]业务范围-创设方B在15池触发四端清退', NULL, 'E2E_C017', 'CN', NULL, '[E2E]创设方B在15池触发四端清退', '[E2E]CRMW创设方禁投B', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E创设禁投', '未上市', NULL, NULL, 'state_owned', 'AA', NULL, 'E2E_C017', '金融', NOW(), '2010-01-01', '101', 'admin'),
(980018, '[E2E]业务范围-创设方在16池触发crmw_rule_alert', NULL, 'E2E_C018', 'CN', NULL, '[E2E]创设方在16池触发crmw_rule_alert', '[E2E]CRMW创设方观察池', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E创设观察', '未上市', NULL, NULL, 'state_owned', 'AA+', NULL, 'E2E_C018', '金融', NOW(), '2010-01-01', '101', 'admin'),
(980019, '[E2E]业务范围-缺内评跳过提醒并记日志', NULL, 'E2E_C019', 'CN', NULL, '[E2E]缺内评跳过提醒并记日志', '[E2E]CRMW创设方缺内评', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E创设缺评', '未上市', NULL, NULL, 'state_owned', 'AA', NULL, 'E2E_C019', '金融', NOW(), '2010-01-01', '101', 'admin'),
(980020, '[E2E]业务范围-担保债/强担保测试担保人', NULL, 'E2E_C020', 'CN', NULL, '[E2E]担保债/强担保测试担保人', '[E2E]担保人1档主体有限公司', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E担保1档', '未上市', NULL, NULL, 'state_owned', 'AAA', NULL, 'E2E_C020', '金融', NOW(), '2010-01-01', '101', 'admin'),
(980021, '[E2E]业务范围-ABS已确认权益人主体', NULL, 'E2E_C021', 'CN', NULL, '[E2E]ABS已确认权益人主体', '[E2E]ABS权益人主体有限公司', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E权益人', '未上市', NULL, NULL, 'state_owned', 'AA+', NULL, 'E2E_C021', '资产管理', NOW(), '2010-01-01', '101', 'admin'),
(980022, '[E2E]业务范围-observer_type为空/移除测试', NULL, 'E2E_C022', 'CN', NULL, '[E2E]observer_type为空/移除测试', '[E2E]观察名单移除测试主体', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E观察移除', '未上市', NULL, NULL, 'state_owned', 'AA+', NULL, 'E2E_C022', '制造', NOW(), '2010-01-01', '101', 'admin'),
(980023, '[E2E]业务范围-非空但无法识别档位外评', NULL, 'E2E_C023', 'CN', NULL, '[E2E]非空但无法识别档位外评', '[E2E]不可识别外评主体', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E脏外评', '未上市', NULL, NULL, 'state_owned', '--', NULL, 'E2E_C023', '制造', NOW(), '2010-01-01', '101', 'admin'),
(980024, '[E2E]业务范围-外评超过1年不计入近一年最低外评', NULL, 'E2E_C024', 'CN', NULL, '[E2E]外评超过1年不计入近一年最低外评', '[E2E]超一年历史低评主体', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E过期低评', '未上市', NULL, NULL, 'state_owned', 'AA-', NULL, 'E2E_C024', '制造', NOW(), '2010-01-01', '101', 'admin'),
(980025, '[E2E]业务范围-观察池16先出后入23重点观察', NULL, 'E2E_C025', 'CN', NULL, '[E2E]观察池16先出后入23重点观察', '[E2E]观察2升3切换主体', NULL, 'E2E测试法人', NULL, NULL, '100000万元', 'E2E观察2升3', '未上市', NULL, NULL, 'state_owned', 'AA', NULL, 'E2E_C025', '能源', NOW(), '2010-01-01', '101', 'admin');

-- 观察名单视图表（1=空 / 2=观察 / 3=重点观察 / 空字符串）
INSERT INTO `company_observer_view` (`company_id`, `company_code`, `observer_type`, `isHo`) VALUES
(980001, 'E2E_C001', '1', NULL),
(980002, 'E2E_C002', '1', NULL),
(980003, 'E2E_C003', '1', NULL),
(980004, 'E2E_C004', '1', NULL),
(980005, 'E2E_C005', '1', NULL),
(980006, 'E2E_C006', '1', NULL),
(980007, 'E2E_C007', '1', NULL),
(980008, 'E2E_C008', '1', NULL),
(980009, 'E2E_C009', '2', NULL),
(980010, 'E2E_C010', '1', NULL),
(980011, 'E2E_C011', '3', NULL),
(980012, 'E2E_C012', '1', NULL),
(980013, 'E2E_C013', '1', NULL),
(980014, 'E2E_C014', '1', NULL),
(980015, 'E2E_C015', '1', NULL),
(980016, 'E2E_C016', '1', NULL),
(980017, 'E2E_C017', '1', NULL),
(980018, 'E2E_C018', '2', NULL),
(980019, 'E2E_C019', '1', NULL),
(980020, 'E2E_C020', '1', NULL),
(980021, 'E2E_C021', '1', NULL),
(980023, 'E2E_C023', '1', NULL),
(980024, 'E2E_C024', '1', NULL),
(980025, 'E2E_C025', '3', NULL),
(980022, 'E2E_C022', '', NULL);

-- 主体内评结果明细（E2E_C019 故意缺失内评）
INSERT INTO `t_inv_grade_result` (`id`, `company_id`, `area_id`, `template_id`, `temp_id`, `time`, `cal_score`, `total_score`, `other_score`, `mapping_step`, `steps`, `final_step`, `deal_user_id`, `ts`, `adjust_note`, `template_type`, `weighted_score`, `observe_type`) VALUES
(980001, 980001, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AAA"}', '1', 3, '1', 1, NOW(), '[E2E]矩阵1档/强担保/无观察', 1, 80, 'normal'),
(980002, 980002, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AAA"}', '2+', 3, '2+', 1, NOW(), '[E2E]矩阵2+档', 1, 80, 'normal'),
(980003, 980003, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA+"}', '2', 3, '2', 1, NOW(), '[E2E]矩阵2档', 1, 80, 'normal'),
(980004, 980004, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA+"}', '2-', 3, '2-', 1, NOW(), '[E2E]矩阵2-档/城投财务', 1, 80, 'normal'),
(980005, 980005, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA"}', '3+', 3, '3+', 1, NOW(), '[E2E]矩阵3+档/产业财务', 1, 80, 'normal'),
(980006, 980006, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA"}', '3', 3, '3', 1, NOW(), '[E2E]矩阵3档/CRMW刚好3档不告警', 1, 80, 'normal'),
(980007, 980007, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA-"}', '3-', 3, '3-', 1, NOW(), '[E2E]矩阵3-档/外评AA-', 1, 80, 'normal'),
(980008, 980008, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"A+"}', '4', 3, '4', 1, NOW(), '[E2E]矩阵4档/外评低于AA-', 1, 80, 'normal'),
(980009, 980009, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA+"}', '2', 3, '2', 1, NOW(), '[E2E]ais observe_type=2 观察池16', 1, 80, 'watch'),
(980010, 980010, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA-"}', '3-', 3, '3-', 1, NOW(), '[E2E]已在15禁投库', 1, 80, 'normal'),
(980011, 980011, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA+"}', '2-', 3, '2-', 1, NOW(), '[E2E]ais observe_type=3 重点观察23', 1, 80, 'watch'),
(980012, 980012, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA+"}', '2', 3, '2', 1, NOW(), '[E2E]17池三条件全不命中可自动出池', 1, 80, 'normal'),
(980013, 980013, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":""}', '2', 3, '2', 1, NOW(), '[E2E]空评级留池/命中15或23仍可入', 1, 80, 'normal'),
(980014, 980014, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"A"}', '2', 3, '2', 1, NOW(), '[E2E]机构99不在dict_external_rating_agency', 1, 80, 'normal'),
(980015, 980015, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA+"}', '3', 3, '3', 1, NOW(), '[E2E]CRMW 3档不触发提醒', 1, 80, 'normal'),
(980016, 980016, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA"}', '3-', 3, '3-', 1, NOW(), '[E2E]CRMW <3档触发crmw_rule_alert', 1, 80, 'normal'),
(980017, 980017, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA"}', '3', 3, '3', 1, NOW(), '[E2E]创设方B在15池触发四端清退', 1, 80, 'normal'),
(980018, 980018, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA+"}', '2', 3, '2', 1, NOW(), '[E2E]创设方在16池触发crmw_rule_alert', 1, 80, 'watch'),
(980020, 980020, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AAA"}', '1', 3, '1', 1, NOW(), '[E2E]担保债/强担保测试担保人', 1, 80, 'normal'),
(980021, 980021, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA+"}', '2', 3, '2', 1, NOW(), '[E2E]ABS已确认权益人主体', 1, 80, 'normal'),
(980022, 980022, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA+"}', '2', 3, '2', 1, NOW(), '[E2E]observer_type为空/移除测试', 1, 80, 'normal'),
(980023, 980023, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"--"}', '2', 3, '2', 1, NOW(), '[E2E]非空但无法识别档位外评', 1, 80, 'normal'),
(980024, 980024, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA-"}', '2', 3, '2', 1, NOW(), '[E2E]外评超过1年不计入近一年最低外评', 1, 80, 'normal'),
(980025, 980025, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA"}', '2', 3, '2', 1, NOW(), '[E2E]观察池16先出后入23重点观察', 1, 80, 'watch');

-- 主体最新内评汇总表（E2E_C019 故意缺失内评）
INSERT INTO `v_inv_grade_result` (`windcode`, `windname`, `total_score`, `ts`) VALUES
('E2E_C001', '[E2E]内评1档主体有限公司', '1', NOW()),
('E2E_C002', '[E2E]内评2+档主体有限公司', '2+', NOW()),
('E2E_C003', '[E2E]内评2档主体有限公司', '2', NOW()),
('E2E_C004', '[E2E]内评2-档主体有限公司', '2-', NOW()),
('E2E_C005', '[E2E]内评3+档主体有限公司', '3+', NOW()),
('E2E_C006', '[E2E]内评3档主体有限公司', '3', NOW()),
('E2E_C007', '[E2E]内评3-档主体有限公司', '3-', NOW()),
('E2E_C008', '[E2E]内评4档主体有限公司', '4', NOW()),
('E2E_C009', '[E2E]观察池主体有限公司', '2', NOW()),
('E2E_C010', '[E2E]禁投库主体A有限公司', '3-', NOW()),
('E2E_C011', '[E2E]重点观察主体有限公司', '2-', NOW()),
('E2E_C012', '[E2E]黑名单出池AA+主体', '2', NOW()),
('E2E_C013', '[E2E]黑名单无外评留池主体', '2', NOW()),
('E2E_C014', '[E2E]非认可机构低评主体', '2', NOW()),
('E2E_C015', '[E2E]CRMW创设方3档合规', '3', NOW()),
('E2E_C016', '[E2E]CRMW创设方3-预警', '3-', NOW()),
('E2E_C017', '[E2E]CRMW创设方禁投B', '3', NOW()),
('E2E_C018', '[E2E]CRMW创设方观察池', '2', NOW()),
('E2E_C020', '[E2E]担保人1档主体有限公司', '1', NOW()),
('E2E_C021', '[E2E]ABS权益人主体有限公司', '2', NOW()),
('E2E_C022', '[E2E]观察名单移除测试主体', '2', NOW()),
('E2E_C023', '[E2E]不可识别外评主体', '2', NOW()),
('E2E_C024', '[E2E]超一年历史低评主体', '2', NOW()),
('E2E_C025', '[E2E]观察2升3切换主体', '2', NOW());

-- ==== 补齐扩展段 ====
-- 补齐 t_inv_company 5 个主体
INSERT INTO `t_inv_company` (`id`, `code`, `full_name`, `short_names`, `wind_code`, `industry`, `es_type`, `es_index`, `ts`, `templateId`, `researcher`) VALUES
(980026, 'E2E_C026', '[E2E]黑名单仅命中15池主体', 'E2E仅15', 'E2E_C026', '制造', 'state_owned', 'AA+', NOW(), '101', 'admin'),
(980027, 'E2E_C027', '[E2E]黑名单仅命中23池主体', 'E2E仅23', 'E2E_C027', '制造', 'state_owned', 'AA+', NOW(), '101', 'admin'),
(980028, 'E2E_C028', '[E2E]黑名单仅命中AA-主体', 'E2E仅AA-', 'E2E_C028', '制造', 'state_owned', 'AA-', NOW(), '101', 'admin'),
(980029, 'E2E_C029', '[E2E]ABS多关联差额承诺人', 'E2E差额人', 'E2E_C029', '金融', 'state_owned', 'AA+', NOW(), '101', 'admin'),
(980030, 'E2E_C030', '[E2E]ABS多关联债务主体', 'E2E债务人', 'E2E_C030', '制造', 'state_owned', 'AA', NOW(), '101', 'admin');

-- 补齐 v_inv_grade_result 5 条
INSERT INTO `v_inv_grade_result` (`windcode`, `windname`, `total_score`, `ts`) VALUES
('E2E_C026', '[E2E]黑名单仅命中15池主体', '2', NOW()),
('E2E_C027', '[E2E]黑名单仅命中23池主体', '2', NOW()),
('E2E_C028', '[E2E]黑名单仅命中AA-主体', '3-', NOW()),
('E2E_C029', '[E2E]ABS多关联差额承诺人', '2', NOW()),
('E2E_C030', '[E2E]ABS多关联债务主体', '3', NOW());

-- ==== 关联修复段01 ====
-- 修复缺陷#5：补齐 E2E_C026~E2E_C030 的观察名单视图与内评结果明细
INSERT INTO `company_observer_view` (`company_id`, `company_code`, `observer_type`, `isHo`) VALUES
(980026, 'E2E_C026', '1', NULL),
(980027, 'E2E_C027', '3', NULL),
(980028, 'E2E_C028', '1', NULL),
(980029, 'E2E_C029', '1', NULL),
(980030, 'E2E_C030', '1', NULL);

INSERT INTO `t_inv_grade_result` (`id`, `company_id`, `area_id`, `template_id`, `temp_id`, `time`, `cal_score`, `total_score`, `other_score`, `mapping_step`, `steps`, `final_step`, `deal_user_id`, `ts`, `adjust_note`, `template_type`, `weighted_score`, `observe_type`) VALUES
(980026, 980026, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA+"}', '2', 3, '2', 1, NOW(), '[E2E]黑名单仅命中15池', 1, 80, 'normal'),
(980027, 980027, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA+"}', '2', 3, '2', 1, NOW(), '[E2E]黑名单仅命中23池', 1, 80, 'watch'),
(980028, 980028, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA-"}', '3-', 3, '3-', 1, NOW(), '[E2E]黑名单仅命中AA-', 1, 80, 'normal'),
(980029, 980029, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA+"}', '2', 3, '2', 1, NOW(), '[E2E]ABS多关联差额承诺人', 1, 80, 'normal'),
(980030, 980030, 320000, 101, 1001, '2026-12-01 10:00:00', 80, 80, '{"external_rating":"AA"}', '3', 3, '3', 1, NOW(), '[E2E]ABS多关联债务主体', 1, 80, 'normal');

-- ==== 担保债专项补齐01（ais_inv_analysis）====
INSERT INTO `t_inv_company` (`id`, `code`, `full_name`, `short_names`, `wind_code`, `industry`, `es_type`, `es_index`, `ts`, `templateId`, `researcher`) VALUES
(980031, 'E2E_C031', '[E2E]担保人评级下调主体有限公司', 'E2E担下调', 'E2E_C031', '金融', 'state_owned', 'AA', NOW(), '101', 'admin'),
(980032, 'E2E_C032', '[E2E]发行人评级下调主体有限公司', 'E2E发下调', 'E2E_C032', '制造', 'private', 'A+', NOW(), '101', 'admin');

INSERT INTO `company_observer_view` (`company_id`, `company_code`, `observer_type`, `isHo`) VALUES
(980031, 'E2E_C031', '1', NULL),
(980032, 'E2E_C032', '1', NULL);

INSERT INTO `t_inv_grade_result` (`id`, `company_id`, `area_id`, `template_id`, `temp_id`, `time`, `cal_score`, `total_score`, `other_score`, `mapping_step`, `steps`, `final_step`, `deal_user_id`, `ts`, `adjust_note`, `template_type`, `weighted_score`, `observe_type`) VALUES
(980031, 980031, 320000, 101, 1001, '2026-12-25 10:00:00', 75, 75, '{"external_rating":"AA"}', '3', 3, '3', 1, NOW(), '[E2E]担保人AA+下调至AA', 1, 75, 'normal'),
(980032, 980032, 320000, 101, 1001, '2026-12-25 10:00:00', 70, 70, '{"external_rating":"A+"}', '3-', 3, '3-', 1, NOW(), '[E2E]发行人AA下调至A+', 1, 70, 'normal');

INSERT INTO `v_inv_grade_result` (`windcode`, `windname`, `total_score`, `ts`) VALUES
('E2E_C031', '[E2E]担保人评级下调主体有限公司', '3', NOW()),
('E2E_C032', '[E2E]发行人评级下调主体有限公司', '3-', NOW());

-- ==== 境外债专项补齐01（仅 AIS 特殊境外债发行人，故意不写入 wind_compintroduction）====
INSERT INTO `t_inv_company` (`id`, `code`, `full_name`, `short_names`, `wind_code`, `industry`, `es_type`, `es_index`, `ts`, `templateId`, `researcher`) VALUES
(980033, 'E2E_C033', '[E2E]仅AIS特殊境外债发行人', 'E2E仅AIS境', 'E2E_C033', '金融', 'overseas', 'A', NOW(), '101', 'admin');

INSERT INTO `company_observer_view` (`company_id`, `company_code`, `observer_type`, `isHo`) VALUES
(980033, 'E2E_C033', '1', NULL);

INSERT INTO `t_inv_grade_result` (`id`, `company_id`, `area_id`, `template_id`, `temp_id`, `time`, `cal_score`, `total_score`, `other_score`, `mapping_step`, `steps`, `final_step`, `deal_user_id`, `ts`, `adjust_note`, `template_type`, `weighted_score`, `observe_type`) VALUES
(980033, 980033, 320000, 101, 1001, '2026-12-25 10:00:00', 78, 78, '{"external_rating":"A"}', '2', 3, '2', 1, NOW(), '[E2E]仅AIS特殊境外债发行人回退测试', 1, 78, 'normal');

INSERT INTO `v_inv_grade_result` (`windcode`, `windname`, `total_score`, `ts`) VALUES
('E2E_C033', '[E2E]仅AIS特殊境外债发行人', '2', NOW());
