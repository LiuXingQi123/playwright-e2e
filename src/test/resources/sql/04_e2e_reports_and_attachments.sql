-- ============================================================
-- 04 - 内部报告、外部报告与附件分类样本
-- MySQL version: 8.0.33 | Charset: utf8mb4
-- 说明：覆盖 none/any/internal 限制、手工/内/外库、软删、错配、180天豁免时间窗及股/基附件分类
-- 幂等策略：按 E2E_ 前缀与 980000+ 专属 ID 执行 DELETE（严禁 TRUNCATE）
-- ============================================================

USE `znty_rrs`;
SET NAMES utf8mb4;

DELETE FROM `sys_attachment` WHERE `id` BETWEEN 983201 AND 983299;
DELETE FROM `rrs_report_out` WHERE `id` BETWEEN 983101 AND 983199;
DELETE FROM `rrs_report_in` WHERE `id` BETWEEN 983001 AND 983099;

-- 内部报告库样本
INSERT INTO `rrs_report_in` (`id`, `author_name`, `report_title`, `report_type`, `security_code`, `company_code`, `security_type`, `data_source`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(983001, 'E2E研究员', '[E2E]内部信评报告-矩阵1档', 'bond_in_report', 'E2E_M_GT5_1.IB', 'E2E_C001', 'bond', 'uploaded', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983002, 'E2E研究员', '[E2E]内部报告-近180天豁免样本', 'bond_in_report', 'E2E_M_T13_1.IB', 'E2E_C001', 'bond', 'uploaded', 0, DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 100 DAY)),
(983003, 'E2E研究员', '[E2E]内部报告-超180天过期', 'bond_in_report', 'E2E_M_T13_2.IB', 'E2E_C003', 'bond', 'uploaded', 0, DATE_SUB(NOW(), INTERVAL 200 DAY), DATE_SUB(NOW(), INTERVAL 200 DAY)),
(983004, 'E2E研究员', '[E2E]内部报告-已软删除', 'bond_in_report', 'E2E_M_T35_1.IB', 'E2E_C001', 'bond', 'uploaded', 1, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983005, 'E2E研究员', '[E2E]股票内部入库报告', 'stock_in_report', 'E2E_STK01.SH', NULL, 'stock', 'uploaded', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983006, 'E2E研究员', '[E2E]基金内部入库报告', 'fund_in_report', 'E2E_FND01.SH', NULL, 'fund', 'uploaded', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY));

-- 外部报告库样本
INSERT INTO `rrs_report_out` (`id`, `author_name`, `source_org_name`, `report_title`, `report_type`, `security_code`, `company_code`, `security_type`, `data_source`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(983101, 'E2E券商', '中金证券', '[E2E]外部信评报告-矩阵1档', 'bond_in_report', 'E2E_M_GT5_1.IB', 'E2E_C001', 'bond', 'migrated', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983102, 'E2E券商', '中信证券', '[E2E]外部报告-错配证券', 'bond_in_report', 'E2E_M_GT5_4.IB', 'E2E_C008', 'bond', 'uploaded', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983103, 'E2E券商', '华泰证券', '[E2E]外部报告-已软删除', 'bond_in_report', 'E2E_M_T35_1.IB', 'E2E_C001', 'bond', 'uploaded', 1, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY));

-- 附件样本（含手工/内/外/软删/股票/基金）
INSERT INTO `sys_attachment` (`id`, `table_name`, `main_id`, `source_attachment_id`, `attachment_category`, `file_type`, `original_file_name`, `new_file_name`, `file_size`, `content_type`, `full_url`, `file_name`, `uploader_id`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(983201, 'ip_adjust_log', 980019, NULL, 'credit_report_hand', 'pdf', 'e2e_credit_hand.pdf', 'e2e_credit_hand_1.pdf', 102400, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_credit_hand_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983202, 'ip_adjust_log', 980019, 983001, 'credit_report_in', 'pdf', 'e2e_credit_in.pdf', 'e2e_credit_in_1.pdf', 102400, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_credit_in_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983203, 'ip_adjust_log', 980019, 983101, 'credit_report_out', 'pdf', 'e2e_credit_out.pdf', 'e2e_credit_out_1.pdf', 102400, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_credit_out_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983204, 'ip_adjust_log', 980019, NULL, 'material_hand', 'pdf', 'e2e_material_hand.pdf', 'e2e_material_hand_1.pdf', 51200, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_material_hand_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983205, 'ip_adjust_log', 980020, 983004, 'credit_report_in', 'pdf', 'e2e_deleted_ref.pdf', 'e2e_deleted_ref_1.pdf', 51200, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_deleted_ref_1.pdf', '1', 1, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983206, 'ip_adjust_log_stock', 984001, 983005, 'stock_report_in', 'pdf', 'e2e_stock_in.pdf', 'e2e_stock_in_1.pdf', 51200, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_stock_in_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983207, 'ip_adjust_log_fund', 985001, 983006, 'fund_report_in', 'pdf', 'e2e_fund_in.pdf', 'e2e_fund_in_1.pdf', 51200, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_fund_in_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY));

-- ==== 补齐扩展段 ====
-- 补齐剩余 4 种 ReportType
INSERT INTO `rrs_report_in` (`id`, `author_name`, `report_title`, `report_type`, `security_code`, `company_code`, `security_type`, `data_source`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(983007, 'E2E研究员', '[E2E]债券出库报告', 'bond_out_report', 'E2E_M_GT5_1.IB', 'E2E_C001', 'bond', 'uploaded', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983008, 'E2E研究员', '[E2E]基金出库报告', 'fund_out_report', 'E2E_FND01.SH', NULL, 'fund', 'uploaded', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983009, 'E2E研究员', '[E2E]股票出库报告', 'stock_out_report', 'E2E_STK01.SH', NULL, 'stock', 'uploaded', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983010, 'E2E研究员', '[E2E]其他报告other_report', 'other_report', 'E2E_C001', 'E2E_C001', 'company', 'uploaded', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY));

-- 补齐其余 14 种 AttachmentCategory（20/20 全覆盖）
INSERT INTO `sys_attachment` (`id`, `table_name`, `main_id`, `source_attachment_id`, `attachment_category`, `file_type`, `original_file_name`, `new_file_name`, `file_size`, `content_type`, `full_url`, `file_name`, `uploader_id`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(983208, 'ip_adjust_log', 980019, NULL, 'material_in', 'pdf', 'e2e_material_in.pdf', 'e2e_material_in_1.pdf', 20480, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_material_in_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983209, 'ip_adjust_log', 980019, NULL, 'material_out', 'pdf', 'e2e_material_out.pdf', 'e2e_material_out_1.pdf', 20480, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_material_out_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983210, 'ip_adjust_log', 980019, NULL, 'report_in', 'pdf', 'e2e_report_in.pdf', 'e2e_report_in_1.pdf', 20480, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_report_in_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983211, 'ip_adjust_log', 980019, NULL, 'report_out', 'pdf', 'e2e_report_out.pdf', 'e2e_report_out_1.pdf', 20480, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_report_out_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983212, 'ip_adjust_log_fund', 985001, NULL, 'fund_report_hand', 'pdf', 'e2e_fund_report_hand.pdf', 'e2e_fund_report_hand_1.pdf', 20480, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_fund_report_hand_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983213, 'ip_adjust_log_fund', 985001, NULL, 'fund_report_out', 'pdf', 'e2e_fund_report_out.pdf', 'e2e_fund_report_out_1.pdf', 20480, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_fund_report_out_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983214, 'ip_adjust_log_fund', 985001, NULL, 'fund_material_hand', 'pdf', 'e2e_fund_material_hand.pdf', 'e2e_fund_material_hand_1.pdf', 20480, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_fund_material_hand_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983215, 'ip_adjust_log_fund', 985001, NULL, 'fund_material_in', 'pdf', 'e2e_fund_material_in.pdf', 'e2e_fund_material_in_1.pdf', 20480, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_fund_material_in_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983216, 'ip_adjust_log_fund', 985001, NULL, 'fund_material_out', 'pdf', 'e2e_fund_material_out.pdf', 'e2e_fund_material_out_1.pdf', 20480, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_fund_material_out_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983217, 'ip_adjust_log_stock', 984001, NULL, 'stock_report_hand', 'pdf', 'e2e_stock_report_hand.pdf', 'e2e_stock_report_hand_1.pdf', 20480, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_stock_report_hand_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983218, 'ip_adjust_log_stock', 984001, NULL, 'stock_report_out', 'pdf', 'e2e_stock_report_out.pdf', 'e2e_stock_report_out_1.pdf', 20480, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_stock_report_out_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983219, 'ip_adjust_log_stock', 984001, NULL, 'stock_material_hand', 'pdf', 'e2e_stock_material_hand.pdf', 'e2e_stock_material_hand_1.pdf', 20480, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_stock_material_hand_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983220, 'ip_adjust_log_stock', 984001, NULL, 'stock_material_in', 'pdf', 'e2e_stock_material_in.pdf', 'e2e_stock_material_in_1.pdf', 20480, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_stock_material_in_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983221, 'ip_adjust_log_stock', 984001, NULL, 'stock_material_out', 'pdf', 'e2e_stock_material_out.pdf', 'e2e_stock_material_out_1.pdf', 20480, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_stock_material_out_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY));

-- ==== 开关与报错补齐段04 ====
INSERT INTO `rrs_report_in` (`id`, `author_name`, `report_title`, `report_type`, `security_code`, `company_code`, `security_type`, `data_source`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(983011, 'E2E研究员', '[E2E]内部信评报告-T13_2P同主体100天豁免', 'bond_in_report', 'E2E_M_T13_2P.IB', 'E2E_C002', 'bond', 'uploaded', 0, DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 100 DAY));

INSERT INTO `sys_attachment` (`id`, `table_name`, `main_id`, `source_attachment_id`, `attachment_category`, `file_type`, `original_file_name`, `new_file_name`, `file_size`, `content_type`, `full_url`, `file_name`, `uploader_id`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(983222, 'ip_adjust_log', 980310, 983011, 'credit_report_in', 'pdf', 'e2e_180d_exempt.pdf', 'e2e_180d_exempt_1.pdf', 102400, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_180d_exempt_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 100 DAY));

-- ==== CRMW专项补齐04 ====
INSERT INTO `sys_attachment` (`id`, `table_name`, `main_id`, `source_attachment_id`, `attachment_category`, `file_type`, `original_file_name`, `new_file_name`, `file_size`, `content_type`, `full_url`, `file_name`, `uploader_id`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(983223, 'ip_adjust_log', 980040, 983001, 'credit_report_in', 'pdf', 'e2e_crmw_report.pdf', 'e2e_crmw_report_1.pdf', 102400, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_crmw_report_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY));

-- ==== 报告回填链与超180天对照补齐04 ====
-- 对齐 queryLastCreditReport：rrs_report_in/out 原附件的 file_name 须与 ip_adjust_log 附件一致
INSERT INTO `sys_attachment` (`id`, `table_name`, `main_id`, `source_attachment_id`, `attachment_category`, `file_type`, `original_file_name`, `new_file_name`, `file_size`, `content_type`, `full_url`, `file_name`, `uploader_id`, `is_deleted`, `crte_time`, `updt_time`) VALUES
(983224, 'rrs_report_in', 983011, NULL, 'report_in', 'pdf', 'e2e_180d_exempt.pdf', 'e2e_180d_exempt_1.pdf', 102400, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_180d_exempt_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 100 DAY)),
(983225, 'rrs_report_in', 983001, NULL, 'report_in', 'pdf', 'e2e_credit_in.pdf', 'e2e_credit_in_1.pdf', 102400, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_credit_in_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983226, 'rrs_report_out', 983101, NULL, 'report_out', 'pdf', 'e2e_credit_out.pdf', 'e2e_credit_out_1.pdf', 102400, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_credit_out_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY)),
(983227, 'rrs_report_in', 983003, NULL, 'report_in', 'pdf', 'e2e_over180d_expired.pdf', 'e2e_over180d_expired_1.pdf', 102400, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_over180d_expired_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 200 DAY), DATE_SUB(NOW(), INTERVAL 200 DAY)),
(983228, 'ip_adjust_log', 980437, 983003, 'credit_report_in', 'pdf', 'e2e_over180d_expired.pdf', 'e2e_over180d_expired_1.pdf', 102400, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_over180d_expired_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 200 DAY), DATE_SUB(NOW(), INTERVAL 200 DAY)),
(983229, 'ip_adjust_log', 980445, 983001, 'credit_report_in', 'pdf', 'e2e_submit_30s.pdf', 'e2e_submit_30s_1.pdf', 102400, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_submit_30s_1.pdf', '1', 0, NOW(), NOW()),
(983230, 'ip_adjust_log', 980450, 983001, 'credit_report_in', 'pdf', 'e2e_company_rej11.pdf', 'e2e_company_rej11_1.pdf', 102400, 'application/pdf', '/api/v1/attachments/downloadAttachment', 'e2e/e2e_company_rej11_1.pdf', '1', 0, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY));
