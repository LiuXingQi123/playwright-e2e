-- ============================================================
-- 99 - 一键清理全部 E2E 测试数据（覆盖全部 01-08 脚本，严禁 TRUNCATE）
-- MySQL version: 8.0.33 | Charset: utf8mb4
-- ============================================================

USE `znty_rrs`;
SET NAMES utf8mb4;
DELETE FROM `rule_test_run_log` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_test_run` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_test_case_param` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_test_case` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_param_option` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_param` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_preset_option_item` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_preset_option_set` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_definition` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `rule_category` WHERE `id` BETWEEN 988001 AND 988099;
DELETE FROM `sys_imp_tmp_chk_detl` WHERE `id` BETWEEN 987001 AND 987099;
DELETE FROM `sys_imp_tmp_detl` WHERE `id` BETWEEN 987001 AND 987099;
DELETE FROM `sys_imp_tmp` WHERE `id` BETWEEN 987001 AND 987099;
DELETE FROM `rrs_temp_fund_code_update_log` WHERE `id` BETWEEN 987201 AND 987299;
DELETE FROM `rrs_temp_security_code_update_log` WHERE `id` BETWEEN 987101 AND 987199;
DELETE FROM `sys_attachment` WHERE `id` BETWEEN 983201 AND 983299;
DELETE FROM `rrs_report_out` WHERE `id` BETWEEN 983101 AND 983199;
DELETE FROM `rrs_report_in` WHERE `id` BETWEEN 983001 AND 983099;
DELETE FROM `ip_adjust_fund_snapshot` WHERE `id` BETWEEN 985401 AND 985499;
DELETE FROM `ip_adjust_step_fund` WHERE `id` BETWEEN 985401 AND 985499;
DELETE FROM `ip_pool_status_fund` WHERE `adjust_batch_no` LIKE 'E2E_%' OR `id` BETWEEN 985301 AND 985399;
DELETE FROM `ip_adjust_log_fund` WHERE `id` BETWEEN 985001 AND 985099;
DELETE FROM `rrs_fund_nav` WHERE `fund_code` LIKE 'E2E_%' OR `id` BETWEEN 985201 AND 985299;
DELETE FROM `rrs_temp_fund_code` WHERE `temp_fund_code` LIKE 'E2E_%' OR `id` BETWEEN 985101 AND 985199;
DELETE FROM `rrs_fundinfo` WHERE `fund_code` LIKE 'E2E_%' OR `id` BETWEEN 985001 AND 985099;
DELETE FROM `ip_adjust_stock_snapshot` WHERE `id` BETWEEN 984401 AND 984499;
DELETE FROM `ip_adjust_step_stock` WHERE `id` BETWEEN 984401 AND 984499;
DELETE FROM `ip_pool_status_stock` WHERE `adjust_batch_no` LIKE 'E2E_%' OR `id` BETWEEN 984301 AND 984399;
DELETE FROM `ip_adjust_log_stock` WHERE `id` BETWEEN 984001 AND 984099;
DELETE FROM `rrs_stock_manager` WHERE `stock_code` LIKE 'E2E_%' OR `id` BETWEEN 984201 AND 984299;
DELETE FROM `rrs_stock_rating` WHERE `stock_code` LIKE 'E2E_%' OR `id` BETWEEN 984101 AND 984199;
DELETE FROM `rrs_stockinfo` WHERE `stock_code` LIKE 'E2E_%' OR `id` BETWEEN 984001 AND 984099;
DELETE FROM `ip_crmw_rule_alert` WHERE `id` BETWEEN 980001 AND 980999 OR `context_key` LIKE 'E2E_%';
DELETE FROM `ip_grade_rule_alert` WHERE `id` BETWEEN 980001 AND 980999 OR `context_key` LIKE 'E2E_%';
DELETE FROM `ip_adjust_step` WHERE `adjust_batch_no` LIKE 'E2E_%' OR `id` BETWEEN 980001 AND 980999;
DELETE FROM `ip_adjust_security_snapshot_crmw` WHERE `id` BETWEEN 980001 AND 980999;
DELETE FROM `ip_adjust_security_snapshot` WHERE `id` BETWEEN 980001 AND 980999;
DELETE FROM `ip_pool_status_crmw` WHERE `adjust_batch_no` LIKE 'E2E_%' OR `id` BETWEEN 982001 AND 982999;
DELETE FROM `ip_pool_status` WHERE `adjust_batch_no` LIKE 'E2E_%' OR `id` BETWEEN 981001 AND 981999;
DELETE FROM `ip_adjust_log` WHERE `adjust_batch_no` LIKE 'E2E_%' OR `id` BETWEEN 980001 AND 980999;
DELETE FROM `my_security_pool` WHERE `security_code` LIKE 'E2E_%' OR `id` BETWEEN 980001 AND 980999;
DELETE FROM `rrs_temp_security_code` WHERE `temp_security_code` LIKE 'E2E_%' OR `id` BETWEEN 980001 AND 980999;
DELETE FROM `rrs_securityinfo` WHERE `wind_code` LIKE 'E2E_%';
DELETE FROM `ip_pool_permission` WHERE `id` BETWEEN 986301 AND 986399;
DELETE FROM `ip_pool_auto_rule` WHERE `id` BETWEEN 986251 AND 986299;
DELETE FROM `ip_pool_open_day` WHERE `id` BETWEEN 986201 AND 986249;
DELETE FROM `ip_pool_relation` WHERE `id` BETWEEN 986101 AND 986199;
DELETE FROM `ip_investment_pool` WHERE `id` BETWEEN 986001 AND 986099;

USE `ais_inv_analysis`;
SET NAMES utf8mb4;
DELETE FROM `t_sys_user_role` WHERE `id` BETWEEN 980001 AND 980099;
DELETE FROM `t_sys_user` WHERE `id` BETWEEN 980001 AND 980099;
DELETE FROM `t_sys_role` WHERE `id` BETWEEN 980001 AND 980099;
DELETE FROM `v_inv_grade_result` WHERE `windcode` LIKE 'E2E_%';
DELETE FROM `t_inv_grade_result` WHERE `id` BETWEEN 980001 AND 980999;
DELETE FROM `company_observer_view` WHERE `company_code` LIKE 'E2E_%';
DELETE FROM `t_inv_company` WHERE `code` LIKE 'E2E_%' OR `id` BETWEEN 980001 AND 980999;

USE `ais_inv_ods`;
SET NAMES utf8mb4;
DELETE FROM `wind_companyfinancial` WHERE `COMPANYCODE` LIKE 'E2E_%';
DELETE FROM `wind_cbondchangewindcode` WHERE `OBJECT_ID` LIKE 'E2E_%';
DELETE FROM `wind_windcustomcode` WHERE `OBJECT_ID` LIKE 'E2E_%';
DELETE FROM `wind_cbondissuer` WHERE `object_id` LIKE 'E2E_%';
DELETE FROM `wind_cbondissuerrating` WHERE `object_id` LIKE 'E2E_%';
DELETE FROM `wind_compintroduction` WHERE `COMP_ID` LIKE 'E2E_%';
